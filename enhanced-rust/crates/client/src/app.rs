//! The window: input, timing and the surface that wgpu draws to. The same code runs on a computer and in a browser.
use crate::{files::Files, player::Player};
use funkeys_game::{FONT_LIBRARY, Reader};
use funkeys_render::Renderer;
use std::sync::Arc;
use web_time::{Duration, Instant};
use winit::{
    application::ApplicationHandler,
    event::{ElementState, MouseButton, TouchPhase, WindowEvent},
    event_loop::{ActiveEventLoop, ControlFlow, EventLoop, EventLoopProxy},
    keyboard::{Key, NamedKey},
    window::{CursorIcon, Fullscreen, Window, WindowId},
};

const TITLE: &str = "U.B. Funkeys";

pub struct Setup {
    pub files: Files,
    /// The movie to start with.
    pub movie: String,
}

enum Message {
    Gpu(Box<Opened>),
    File(String, Result<Vec<u8>, String>),
    Failed(String),
}

struct Opened {
    surface: wgpu::Surface<'static>,
    config: wgpu::SurfaceConfiguration,
    device: wgpu::Device,
    queue: wgpu::Queue,
}

struct Gpu {
    surface: wgpu::Surface<'static>,
    config: wgpu::SurfaceConfiguration,
    renderer: Renderer,
}

struct App {
    setup: Setup,
    proxy: EventLoopProxy<Message>,
    window: Option<Arc<Window>>,
    gpu: Option<Gpu>,
    reader: Option<Reader>,
    player: Option<Player>,
    /// Every movie, for turning the pages with Page Up and Page Down. A browser can't list them.
    movies: Vec<String>,
    pointer: [f32; 2],
    down: bool,
    last: Instant,
    next: Option<Instant>,
    shown: bool,
}

/// Runs until the window is closed. In a browser it returns at once and goes on in the background.
pub fn run(setup: Setup) -> Result<(), String> {
    let event_loop = EventLoop::<Message>::with_user_event().build().map_err(|e| e.to_string())?;
    #[cfg_attr(target_arch = "wasm32", allow(unused_mut))]
    let mut app = App {
        #[cfg(not(target_arch = "wasm32"))]
        movies: setup.files.movies(),
        #[cfg(target_arch = "wasm32")]
        movies: Vec::new(),
        setup,
        proxy: event_loop.create_proxy(),
        window: None,
        gpu: None,
        reader: None,
        player: None,
        pointer: [-1.0; 2],
        down: false,
        last: Instant::now(),
        next: None,
        shown: false,
    };
    #[cfg(target_arch = "wasm32")]
    {
        use winit::platform::web::EventLoopExtWebSys;
        event_loop.spawn_app(app);
        Ok(())
    }
    #[cfg(not(target_arch = "wasm32"))]
    event_loop.run_app(&mut app).map_err(|e| e.to_string())
}

async fn open_gpu(window: Arc<Window>) -> Result<Opened, String> {
    let mut descriptor = wgpu::InstanceDescriptor::new_without_display_handle();
    descriptor.backends = wgpu::Backends::from_env().unwrap_or(wgpu::Backends::all());
    #[cfg(target_arch = "wasm32")]
    let instance = wgpu::util::new_instance_with_webgpu_detection(descriptor).await;
    #[cfg(not(target_arch = "wasm32"))]
    let instance = wgpu::Instance::new(descriptor);
    let size = window.inner_size();
    let surface = instance.create_surface(window).map_err(|e| e.to_string())?;
    let options = wgpu::RequestAdapterOptions { compatible_surface: Some(&surface), ..Default::default() };
    let adapter = instance.request_adapter(&options).await.map_err(|e| e.to_string())?;
    log::info!("{:?}", adapter.get_info());
    let required_limits = wgpu::Limits::downlevel_webgl2_defaults().using_resolution(adapter.limits());
    let descriptor = wgpu::DeviceDescriptor { required_limits, ..Default::default() };
    let (device, queue) = adapter.request_device(&descriptor).await.map_err(|e| e.to_string())?;
    let config = surface.get_default_config(&adapter, size.width.max(1), size.height.max(1));
    let mut config = config.ok_or("the display is not supported")?;
    // Flash mixes colours as they are
    if let Some(f) = surface.get_capabilities(&adapter).formats.iter().find(|f| !f.has_srgb_suffix()) {
        config.format = *f;
    }
    config.present_mode = wgpu::PresentMode::AutoVsync;
    config.desired_maximum_frame_latency = 1;
    surface.configure(&device, &config);
    Ok(Opened { surface, config, device, queue })
}

impl App {
    fn size(&self) -> (u32, u32) {
        self.gpu.as_ref().map_or((800, 600), |g| (g.config.width, g.config.height))
    }

    fn load(&self, name: &str) {
        let (files, proxy, name) = (self.setup.files.clone(), self.proxy.clone(), name.to_string());
        #[cfg(target_arch = "wasm32")]
        wasm_bindgen_futures::spawn_local(async move {
            let file = files.fetch(&name).await;
            let _ = proxy.send_event(Message::File(name, file));
        });
        #[cfg(not(target_arch = "wasm32"))]
        std::thread::spawn(move || {
            let file = files.read(&name);
            let _ = proxy.send_event(Message::File(name, file));
        });
    }

    fn turn(&mut self, by: isize) {
        if self.movies.is_empty() {
            return;
        }
        let now = self.movies.iter().position(|m| m.eq_ignore_ascii_case(&self.setup.movie)).unwrap_or(0);
        let next = (now as isize + by).rem_euclid(self.movies.len() as isize) as usize;
        self.setup.movie = self.movies[next].clone();
        self.load(&self.setup.movie);
    }

    fn fail(&self, message: &str) {
        log::error!("{message}");
        #[cfg(target_arch = "wasm32")]
        crate::web::fail(message);
        #[cfg(not(target_arch = "wasm32"))]
        if let Some(w) = &self.window {
            w.set_title(&format!("{TITLE} - {message}"));
        }
    }

    fn open(&mut self, name: String, file: Result<Vec<u8>, String>) {
        if name == FONT_LIBRARY && self.reader.is_none() {
            let file = file.inspect_err(|e| log::warn!("no shared fonts: {e}"));
            self.reader = Some(Reader::new(file.as_deref().ok()));
            self.load(&self.setup.movie);
            return;
        }
        // the page may have been turned again in the meantime
        let Some(reader) = self.reader.as_ref().filter(|_| name == self.setup.movie) else { return };
        match file.and_then(|f| Player::read(reader, &f)) {
            Ok(player) => {
                self.player = Some(player);
                self.last = Instant::now();
                if let Some(w) = &self.window {
                    w.set_title(&format!("{TITLE} - {name}"));
                }
            }
            Err(e) => self.fail(&e),
        }
    }

    fn point(&mut self) {
        let size = self.size();
        if let Some(player) = &mut self.player
            && player.point(self.pointer, self.down, size)
            && let Some(w) = &self.window
        {
            w.request_redraw();
            w.set_cursor(if player.over_button() { CursorIcon::Pointer } else { CursorIcon::Default });
        }
    }

    fn draw(&mut self) {
        let now = Instant::now();
        let passed = now.duration_since(self.last).as_secs_f64();
        self.last = now;
        let size = self.size();
        let (Some(gpu), Some(player)) = (&mut self.gpu, &mut self.player) else { return };
        player.update(passed);
        let picture = match gpu.surface.get_current_texture() {
            wgpu::CurrentSurfaceTexture::Success(p) => p,
            wgpu::CurrentSurfaceTexture::Suboptimal(_)
            | wgpu::CurrentSurfaceTexture::Outdated
            | wgpu::CurrentSurfaceTexture::Lost => {
                gpu.surface.configure(gpu.renderer.device(), &gpu.config);
                if let Some(w) = &self.window {
                    w.request_redraw();
                }
                return;
            }
            _ => return,
        };
        player.draw(&mut gpu.renderer, &picture.texture.create_view(&Default::default()), size);
        gpu.renderer.queue().present(picture);
        if !self.shown {
            self.shown = true;
            #[cfg(target_arch = "wasm32")]
            crate::web::ready();
        }
    }
}

impl ApplicationHandler<Message> for App {
    fn resumed(&mut self, event_loop: &ActiveEventLoop) {
        if self.window.is_some() {
            return;
        }
        let attributes = Window::default_attributes().with_title(TITLE);
        #[cfg(target_arch = "wasm32")]
        let attributes = {
            use winit::platform::web::WindowAttributesExtWebSys;
            attributes.with_canvas(crate::web::canvas())
        };
        #[cfg(not(target_arch = "wasm32"))]
        let attributes = attributes.with_inner_size(winit::dpi::LogicalSize::new(1200.0, 900.0));
        let window = match event_loop.create_window(attributes) {
            Ok(w) => Arc::new(w),
            Err(e) => return self.fail(&e.to_string()),
        };
        self.window = Some(window.clone());
        let proxy = self.proxy.clone();
        let open = async move {
            let _ = proxy.send_event(match open_gpu(window).await {
                Ok(gpu) => Message::Gpu(Box::new(gpu)),
                Err(e) => Message::Failed(e),
            });
        };
        #[cfg(target_arch = "wasm32")]
        wasm_bindgen_futures::spawn_local(open);
        #[cfg(not(target_arch = "wasm32"))]
        pollster::block_on(open);
        self.load(FONT_LIBRARY);
    }

    fn user_event(&mut self, _: &ActiveEventLoop, message: Message) {
        match message {
            Message::Gpu(gpu) => {
                let Opened { surface, config, device, queue } = *gpu;
                self.gpu = Some(Gpu { surface, renderer: Renderer::new(device, queue, config.format), config });
                // the window may have changed its size while the graphics card was opened
                if let Some(size) = self.window.as_ref().map(|w| w.inner_size()) {
                    self.resize(size.width, size.height);
                }
            }
            Message::File(name, file) => self.open(name, file),
            Message::Failed(e) => self.fail(&e),
        }
        if let Some(w) = &self.window {
            w.request_redraw();
        }
    }

    fn about_to_wait(&mut self, event_loop: &ActiveEventLoop) {
        match self.next {
            Some(next) if next > Instant::now() => event_loop.set_control_flow(ControlFlow::WaitUntil(next)),
            Some(_) => {
                self.next = None;
                event_loop.set_control_flow(ControlFlow::Wait);
                if let Some(w) = &self.window {
                    w.request_redraw();
                }
            }
            None => event_loop.set_control_flow(ControlFlow::Wait),
        }
    }

    fn window_event(&mut self, event_loop: &ActiveEventLoop, _: WindowId, event: WindowEvent) {
        match event {
            WindowEvent::CloseRequested => event_loop.exit(),
            WindowEvent::Resized(size) => self.resize(size.width, size.height),
            WindowEvent::RedrawRequested => {
                self.draw();
                // the next picture is due with the movie's next frame
                if let Some(player) = &self.player {
                    self.next = Some(self.last + Duration::from_secs_f64(player.wait));
                }
            }
            WindowEvent::CursorMoved { position, .. } => {
                self.pointer = [position.x as f32, position.y as f32];
                self.point();
            }
            WindowEvent::CursorLeft { .. } => {
                self.pointer = [-1.0; 2];
                self.point();
            }
            WindowEvent::MouseInput { state, button: MouseButton::Left, .. } => {
                self.down = state == ElementState::Pressed;
                self.point();
            }
            WindowEvent::Touch(touch) => {
                self.pointer = [touch.location.x as f32, touch.location.y as f32];
                self.down = matches!(touch.phase, TouchPhase::Started | TouchPhase::Moved);
                if !self.down {
                    self.point();
                    self.pointer = [-1.0; 2];
                }
                self.point();
            }
            WindowEvent::KeyboardInput { event, .. } if event.state == ElementState::Pressed => match event.logical_key {
                Key::Named(NamedKey::PageDown) => self.turn(1),
                Key::Named(NamedKey::PageUp) => self.turn(-1),
                Key::Named(NamedKey::F11) if !event.repeat => {
                    if let Some(w) = &self.window {
                        w.set_fullscreen(w.fullscreen().is_none().then_some(Fullscreen::Borderless(None)));
                    }
                }
                _ => {}
            },
            _ => {}
        }
    }
}

impl App {
    fn resize(&mut self, width: u32, height: u32) {
        if let Some(gpu) = &mut self.gpu
            && width > 0
            && height > 0
        {
            let most = gpu.renderer.device().limits().max_texture_dimension_2d;
            (gpu.config.width, gpu.config.height) = (width.min(most), height.min(most));
            gpu.surface.configure(gpu.renderer.device(), &gpu.config);
            if let Some(w) = &self.window {
                w.request_redraw();
            }
        }
    }
}
