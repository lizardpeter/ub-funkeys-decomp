//! Plays original movies without a window and saves pictures of them:
//!
//!     cargo run --release --example capture -- <folder of the original> <out folder> <scale> <movie.swf>[@frame,frame...]...
//!
//! A frame is how many times the movie moved on before its picture is taken; without any, it is taken at the start.
use funkeys::{
    files::Files,
    player::{FONT_LIBRARY, Reader},
};
use funkeys_render::Renderer;

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let scale: f32 = args[2].parse().expect("a scale");
    let instance = wgpu::Instance::new(wgpu::InstanceDescriptor::new_without_display_handle());
    let adapter = pollster::block_on(instance.request_adapter(&Default::default())).expect("a graphics card or a stand-in");
    let (device, queue) = pollster::block_on(adapter.request_device(&wgpu::DeviceDescriptor {
        required_limits: wgpu::Limits::downlevel_webgl2_defaults().using_resolution(adapter.limits()),
        ..Default::default()
    }))
    .expect("a device");
    let format = wgpu::TextureFormat::Rgba8Unorm;
    let mut renderer = Renderer::new(device.clone(), queue.clone(), format);
    let files = Files(args[0].clone());
    let reader = Reader::new(files.read(FONT_LIBRARY).ok().as_deref());
    for arg in &args[3..] {
        let (path, frames) = arg.rsplit_once('@').unwrap_or((arg, "0"));
        let mut player = reader.read(&files.read(path).expect(path)).expect(path);
        let movie = player.movie.clone();
        let (w, h) = ((movie.stage.width() * scale).ceil() as u32, (movie.stage.height() * scale).ceil() as u32);
        let target = device.create_texture(&wgpu::TextureDescriptor {
            label: None,
            size: wgpu::Extent3d { width: w, height: h, depth_or_array_layers: 1 },
            mip_level_count: 1,
            sample_count: 1,
            dimension: wgpu::TextureDimension::D2,
            format,
            usage: wgpu::TextureUsages::RENDER_ATTACHMENT | wgpu::TextureUsages::COPY_SRC,
            view_formats: &[],
            texture_binding_view_dimension: None,
        });
        let mut now = 0;
        for frame in frames.split(',').map(|f| f.parse::<u32>().expect("a frame")) {
            while now < frame {
                player.stage.tick();
                now += 1;
            }
            player.draw(&mut renderer, &target.create_view(&Default::default()), (w, h));
            let stride = (w * 4).next_multiple_of(256);
            let buffer = device.create_buffer(&wgpu::BufferDescriptor {
                label: None,
                size: u64::from(stride * h),
                usage: wgpu::BufferUsages::COPY_DST | wgpu::BufferUsages::MAP_READ,
                mapped_at_creation: false,
            });
            let mut encoder = device.create_command_encoder(&Default::default());
            encoder.copy_texture_to_buffer(
                target.as_image_copy(),
                wgpu::TexelCopyBufferInfo {
                    buffer: &buffer,
                    layout: wgpu::TexelCopyBufferLayout { offset: 0, bytes_per_row: Some(stride), rows_per_image: None },
                },
                target.size(),
            );
            queue.submit([encoder.finish()]);
            buffer.slice(..).map_async(wgpu::MapMode::Read, |r| r.expect("the picture"));
            device.poll(wgpu::PollType::wait_indefinitely()).expect("the picture");
            let data = buffer.slice(..).get_mapped_range().expect("the picture");
            let rows: Vec<u8> = data.chunks(stride as usize).flat_map(|r| &r[..(w * 4) as usize]).copied().collect();
            let name = std::path::Path::new(path).file_stem().unwrap_or_default().to_string_lossy();
            image::save_buffer(format!("{}/{name}-{frame}.png", args[1]), &rows, w, h, image::ColorType::Rgba8)
                .expect("a file");
        }
    }
}
