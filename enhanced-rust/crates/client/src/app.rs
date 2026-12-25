//! The window: input, timing and the surface that wgpu draws to. The same code runs on a computer and in a browser.
use crate::{
    files::Files,
    keep::Keep,
    keys,
    player::{Player, fit},
    session::Session,
};
use funkeys_game::{FONT_LIBRARY, MAIN, Reader, Wanted};
use funkeys_render::Renderer;
use std::sync::Arc;
use web_time::{Duration, Instant};
use winit::{
    application::ApplicationHandler,
    event::{ElementState, KeyEvent, MouseButton, MouseScrollDelta, TouchPhase, WindowEvent},
    event_loop::{ActiveEventLoop, ControlFlow, EventLoop, EventLoopProxy},
    keyboard::{Key, NamedKey},
    window::{CursorIcon, Fullscreen, Window, WindowId},
};

const TITLE: &str = "U.B. Funkeys";

pub struct Setup {
    pub files: Files,
    /// A movie to look at without its scripts. None for the game.
    pub movie: Option<String>,
    pub keep: Keep,
}

enum Message {
    Gpu(Box<Opened>),
    File(Purpose, Result<Vec<u8>, String>),
    Failed(String),
}

/// What a file is for.
enum Purpose {
    Fonts,
    /// The game's main movie, or the one to look at.
    Start,
    Wanted(Wanted),
}

enum Show {
    Nothing,
    Art(Player),
    Game(Box<Session>),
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
    files: Files,
    movie: Option<String>,
    /// Until the game takes it.
    keep: Option<Keep>,
    proxy: EventLoopProxy<Message>,
    window: Option<Arc<Window>>,
    gpu: Option<Gpu>,
    reader: Option<Reader>,
    show: Show,
    /// A second wish to close is not to be argued with.
    closing: bool,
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
        files: setup.files,
        movie: setup.movie,
        keep: Some(setup.keep),
        proxy: event_loop.create_proxy(),
        window: None,
        gpu: None,
        reader: None,
        show: Show::Nothing,
        closing: false,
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

    fn load(&self, name: &str, purpose: Purpose) {
        let (files, proxy, name) = (self.files.clone(), self.proxy.clone(), name.to_string());
        #[cfg(target_arch = "wasm32")]
        wasm_bindgen_futures::spawn_local(async move {
            let file = files.fetch(&name).await;
            let _ = proxy.send_event(Message::File(purpose, file));
        });
        // A file on the disk is there sooner than another thread.
        #[cfg(not(target_arch = "wasm32"))]
        let _ = proxy.send_event(Message::File(purpose, files.read(&name)));
    }

    fn redraw(&self) {
        if let Some(w) = &self.window {
            w.request_redraw();
        }
    }

    fn title(&self, more: &str) {
        if let Some(w) = &self.window {
            w.set_title(&if more.is_empty() { TITLE.to_string() } else { format!("{TITLE} - {more}") });
        }
    }

    fn fail(&self, message: &str) {
        log::error!("{message}");
        #[cfg(target_arch = "wasm32")]
        crate::web::fail(message);
        #[cfg(not(target_arch = "wasm32"))]
        self.title(message);
    }

    fn open(&mut self, purpose: Purpose, file: Result<Vec<u8>, String>) {
        match purpose {
            Purpose::Fonts => {
                let file = file.inspect_err(|e| log::warn!("no shared fonts: {e}"));
                self.reader = Some(Reader::new(file.as_deref().ok()));
                self.load(self.movie.as_deref().unwrap_or(MAIN), Purpose::Start);
            }
            Purpose::Start => {
                let Some(reader) = &self.reader else { return };
                let show = file.and_then(|f| match (&self.movie, self.keep.take()) {
                    (None, Some(keep)) => Ok(Show::Game(Box::new(Session::new(&f, reader.clone(), keep)?))),
                    _ => Ok(Show::Art(Player::read(reader, &f)?)),
                });
                match show {
                    Ok(show) => (self.show, self.last) = (show, Instant::now()),
                    Err(e) => self.fail(&e),
                }
            }
            Purpose::Wanted(w) => {
                if let Show::Game(session) = &mut self.show {
                    session.arrived(&w, file);
                }
            }
        }
        self.fetch();
    }

    /// Reads what the game waits for.
    fn fetch(&mut self) {
        if let Show::Game(session) = &mut self.show {
            for w in session.wanted() {
                self.load(w.name, Purpose::Wanted(w));
            }
        }
    }

    /// Tells the stage about the pointer.
    fn point(&mut self, press: Option<bool>) {
        let size = self.size();
        let (stage, hand, hidden) = match &mut self.show {
            Show::Nothing => return,
            Show::Art(p) => (p.movie.stage, p.over_button(), false),
            Show::Game(s) => {
                let (hand, hidden) = s.game.vm.cursor();
                (s.game.stage(), hand, hidden)
            }
        };
        let at = fit(stage, size).invert().map_or([-1.0; 2], |m| m.apply(self.pointer));
        self.down = press.unwrap_or(self.down);
        match &mut self.show {
            Show::Nothing => {}
            Show::Art(p) => p.point(at, self.down),
            Show::Game(s) => {
                s.game.vm.pointer_moved(at[0], at[1]);
                if let Some(down) = press {
                    s.wake();
                    s.game.vm.pointer_pressed(down);
                }
            }
        }
        if let Some(w) = &self.window {
            // the game draws its own pointer, but only on its stage
            w.set_cursor_visible(!(hidden && stage.contains(at)));
            w.set_cursor(if hand { CursorIcon::Pointer } else { CursorIcon::Default });
        }
        self.fetch();
        self.redraw();
    }

    fn key(&mut self, event: &KeyEvent) {
        let down = event.state == ElementState::Pressed;
        if down && event.logical_key == Key::Named(NamedKey::F11) && !event.repeat {
            if let Some(w) = &self.window {
                w.set_fullscreen(w.fullscreen().is_none().then_some(Fullscreen::Borderless(None)));
            }
            return;
        }
        let Show::Game(session) = &mut self.show else { return };
        session.wake();
        // figures without the hub
        let turn = match event.logical_key {
            Key::Named(NamedKey::PageDown) => Some(1),
            Key::Named(NamedKey::PageUp) => Some(-1),
            Key::Named(NamedKey::End) => Some(0),
            _ => None,
        };
        if let Some(by) = turn {
            if down && by == 0 {
                session.take_figure_off();
                self.title("");
            } else if down {
                let name = session.turn_figure(by).unwrap_or_default().to_string();
                self.title(&name);
            }
            return;
        }
        if let Some(key) = keys::key(event) {
            session.game.vm.key(&key, down);
        }
        self.fetch();
        self.redraw();
    }

    fn draw(&mut self) {
        let now = Instant::now();
        let passed = now.duration_since(self.last).as_secs_f64();
        self.last = now;
        let size = self.size();
        let wait = match &mut self.show {
            Show::Nothing => return,
            Show::Art(p) => {
                p.update(passed);
                p.wait
            }
            Show::Game(s) => {
                s.update(passed);
                s.game.vm.wait() / 1000.0
            }
        };
        // the next picture is due when something moves again
        self.next = Some(now + Duration::from_secs_f64(wait.max(0.001)));
        self.fetch();
        let Some(gpu) = &mut self.gpu else { return };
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
        let to = picture.texture.create_view(&Default::default());
        match &self.show {
            Show::Nothing => {}
            Show::Art(p) => p.draw(&mut gpu.renderer, &to, size),
            Show::Game(s) => s.draw(&mut gpu.renderer, &to, size),
        }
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
        self.load(FONT_LIBRARY, Purpose::Fonts);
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
            Message::File(purpose, file) => self.open(purpose, file),
            Message::Failed(e) => self.fail(&e),
        }
        self.redraw();
    }

    fn about_to_wait(&mut self, event_loop: &ActiveEventLoop) {
        match self.next {
            Some(next) if next > Instant::now() => event_loop.set_control_flow(ControlFlow::WaitUntil(next)),
            Some(_) => {
                self.next = None;
                event_loop.set_control_flow(ControlFlow::Wait);
                self.redraw();
            }
            None => event_loop.set_control_flow(ControlFlow::Wait),
        }
    }

    fn window_event(&mut self, event_loop: &ActiveEventLoop, _: WindowId, event: WindowEvent) {
        match event {
            WindowEvent::CloseRequested => match &mut self.show {
                // the game asks whether that is meant, and saves
                Show::Game(s) if !self.closing => {
                    s.game.close();
                    self.closing = true;
                }
                _ => event_loop.exit(),
            },
            WindowEvent::Focused(false) | WindowEvent::Occluded(true) => {
                if let Show::Game(s) = &mut self.show {
                    s.save();
                }
            }
            WindowEvent::Resized(size) => self.resize(size.width, size.height),
            WindowEvent::RedrawRequested => {
                self.draw();
                if let Show::Game(s) = &mut self.show {
                    if s.game.closed {
                        event_loop.exit();
                    }
                    if let (Some(full), Some(w)) = (s.game.full_screen.take(), &self.window) {
                        w.set_fullscreen(full.then_some(Fullscreen::Borderless(None)));
                    }
                }
            }
            WindowEvent::CursorMoved { position, .. } => {
                self.pointer = [position.x as f32, position.y as f32];
                self.point(None);
            }
            WindowEvent::MouseInput { state, button: MouseButton::Left, .. } => {
                self.point(Some(state == ElementState::Pressed));
            }
            WindowEvent::MouseInput { state: ElementState::Pressed, button: MouseButton::Right, .. } => {
                let size = self.size();
                if let Show::Game(s) = &mut self.show
                    && let Some(m) = fit(s.game.stage(), size).invert()
                {
                    let [x, y] = m.apply(self.pointer);
                    s.game.right_click(x, y);
                }
            }
            WindowEvent::MouseWheel { delta, .. } => {
                let lines = match delta {
                    MouseScrollDelta::LineDelta(_, y) => f64::from(y) * 3.0,
                    MouseScrollDelta::PixelDelta(p) => p.y / 20.0,
                };
                if let Show::Game(s) = &mut self.show {
                    s.game.vm.wheel(lines);
                }
            }
            WindowEvent::Touch(touch) => {
                self.pointer = [touch.location.x as f32, touch.location.y as f32];
                self.point(match touch.phase {
                    TouchPhase::Started => Some(true),
                    TouchPhase::Moved => None,
                    TouchPhase::Ended | TouchPhase::Cancelled => Some(false),
                });
            }
            WindowEvent::KeyboardInput { event, .. } => self.key(&event),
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
