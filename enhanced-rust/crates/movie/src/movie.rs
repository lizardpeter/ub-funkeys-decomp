//! Reads an original movie (.swf) into a form that is quick to play and draw.
use crate::{Drawing, Field, Font, Label, Matrix, Morph, Rect, Tint, bitmap::Bitmap};
use std::{collections::HashMap, sync::Arc};
use swf::Tag;

pub struct Movie {
    /// No other movie in this run has it.
    pub id: u64,
    /// How large its file is.
    pub size: usize,
    /// 7 to 10 in this game.
    pub version: u8,
    /// Whether it is written in ActionScript 3, as the Paradox Green games are.
    pub script3: bool,
    pub stage: Rect,
    pub frame_rate: f32,
    pub background: [u8; 4],
    pub characters: HashMap<u16, Character>,
    pub root: Arc<Timeline>,
    /// Names given to characters for use from scripts.
    pub exports: HashMap<String, u16>,
    /// Scripts that run once before anything else, with the character they belong to.
    pub init_scripts: Vec<(u16, Arc<[u8]>)>,
}

#[derive(Clone)]
pub enum Character {
    Drawing(Arc<Drawing>),
    Morph(Arc<Morph>),
    Bitmap(Arc<Bitmap>),
    Clip(Arc<Timeline>),
    Button(Arc<Button>),
    Label(Arc<Label>),
    Field(Arc<Field>),
    Font(Arc<Font>),
    Sound(Arc<Sound>),
}

#[derive(Default)]
pub struct Timeline {
    pub frames: Vec<Frame>,
    /// Lower case, as Flash finds them in any case. Frames count from 0.
    pub labels: HashMap<String, usize>,
    pub stream: Option<Stream>,
    /// How long its part of the file is. Scripts take a clip without any for one that nothing was loaded into.
    pub bytes: usize,
}

/// Sound that goes along with a timeline, in one piece.
pub struct Stream {
    pub format: swf::SoundFormat,
    /// The frame that it starts in.
    pub first: usize,
    pub data: Vec<u8>,
    /// Where in `data` each frame's part starts, by frame.
    pub parts: Vec<(usize, usize)>,
}

#[derive(Default)]
pub struct Frame {
    pub ops: Vec<Op>,
}

/// What a frame does, in this order.
pub enum Op {
    Place(Box<Place>),
    Remove(u16),
    Script(Arc<[u8]>),
    Sound(u16, Box<swf::SoundInfo>),
}

/// Puts a character on a depth, or changes the one there. None leaves a thing as it is.
#[derive(Clone, Default)]
pub struct Place {
    pub depth: u16,
    pub character: Option<u16>,
    /// Whether something must already be there.
    pub moves: bool,
    pub matrix: Option<Matrix>,
    pub tint: Option<Tint>,
    pub ratio: Option<u16>,
    pub name: Option<Arc<str>>,
    pub clip_depth: Option<u16>,
    pub filters: Option<Arc<[swf::Filter]>>,
    pub blend: Option<swf::BlendMode>,
    pub visible: Option<bool>,
    pub events: Arc<[Event]>,
}

pub struct Event {
    pub on: swf::ClipEventFlag,
    pub key: Option<u8>,
    pub script: Arc<[u8]>,
}

pub struct Button {
    pub records: Vec<ButtonRecord>,
    pub actions: Vec<(swf::ButtonActionCondition, Arc<[u8]>)>,
    /// Played on: out, over, press, release.
    pub sounds: [Option<(u16, swf::SoundInfo)>; 4],
}

pub struct ButtonRecord {
    pub states: swf::ButtonState,
    pub character: u16,
    pub depth: u16,
    pub matrix: Matrix,
    pub tint: Tint,
    pub filters: Arc<[swf::Filter]>,
    pub blend: swf::BlendMode,
}

pub struct Sound {
    pub format: swf::SoundFormat,
    pub samples: u32,
    pub data: Vec<u8>,
}

/// Finds the movie at an address inside the game's folder, for movies that take fonts from it.
pub type Library<'a> = &'a dyn Fn(&str) -> Option<Arc<Movie>>;

struct Reader<'l> {
    library: Library<'l>,
    encoding: &'static swf::Encoding,
    tables: Vec<u8>,
    characters: HashMap<u16, Character>,
    pictures: HashMap<u16, Arc<Bitmap>>,
    fonts: HashMap<u16, Arc<Font>>,
    /// Fonts of the oldest kind get their letters' codes from a tag of their own.
    old_fonts: HashMap<u16, swf::FontV1>,
    button_sounds: Vec<swf::ButtonSounds>,
    buttons: HashMap<u16, Button>,
    exports: HashMap<String, u16>,
    init_scripts: Vec<(u16, Arc<[u8]>)>,
    background: [u8; 4],
    script3: bool,
    clip_bytes: HashMap<u16, usize>,
}

impl Movie {
    pub fn read(file: &[u8], library: Library) -> Result<Movie, String> {
        let open = swf::decompress_swf(file).map_err(|e| e.to_string())?;
        let version = open.header.version();
        let movie = swf::parse_swf(&open).map_err(|e| e.to_string())?;
        let mut reader = Reader {
            library,
            encoding: swf::SwfStr::encoding_for_version(version),
            tables: Vec::new(),
            characters: HashMap::new(),
            pictures: HashMap::new(),
            fonts: HashMap::new(),
            old_fonts: HashMap::new(),
            button_sounds: Vec::new(),
            buttons: HashMap::new(),
            exports: HashMap::new(),
            init_scripts: Vec::new(),
            background: [255; 4],
            script3: false,
            clip_bytes: clip_bytes(&open.data),
        };
        let root = Arc::new(reader.timeline(&movie.tags, movie.header.num_frames().into()));
        for sounds in std::mem::take(&mut reader.button_sounds) {
            if let Some(button) = reader.buttons.get_mut(&sounds.id) {
                let four =
                    [sounds.over_to_up_sound, sounds.up_to_over_sound, sounds.over_to_down_sound, sounds.down_to_over_sound];
                button.sounds = four;
            }
        }
        reader.characters.extend(reader.buttons.drain().map(|(id, b)| (id, Character::Button(Arc::new(b)))));
        Ok(Movie {
            id: crate::drawing::fresh_id(),
            size: file.len(),
            version,
            script3: reader.script3,
            stage: Rect::from(movie.header.stage_size()),
            frame_rate: movie.header.frame_rate().to_f32(),
            background: reader.background,
            characters: reader.characters,
            root,
            exports: reader.exports,
            init_scripts: reader.init_scripts,
        })
    }

    /// A movie that only shows a picture (JPEG, PNG or GIF).
    pub fn picture(file: &[u8]) -> Result<Movie, String> {
        let bitmap = Bitmap::file(&[], file, &[]);
        let pixels = bitmap.decode().ok_or("not a picture")?;
        let (w, h) = (pixels.width as f32, pixels.height as f32);
        let bitmap = Arc::new(Bitmap::new(pixels));
        let drawing = Drawing::new(vec![crate::canvas::picture(bitmap)]);
        let place = Place { depth: 1, character: Some(1), ..Place::default() };
        let frame = Frame { ops: vec![Op::Place(Box::new(place))] };
        Ok(Movie {
            id: crate::drawing::fresh_id(),
            size: file.len(),
            stage: Rect::new(0.0, 0.0, w, h),
            characters: HashMap::from([(1, Character::Drawing(Arc::new(drawing)))]),
            root: Arc::new(Timeline { frames: vec![frame], ..Timeline::default() }),
            ..Movie::empty()
        })
    }

    /// A movie with nothing in it.
    pub fn empty() -> Movie {
        Movie {
            id: crate::drawing::fresh_id(),
            size: 0,
            version: 8,
            script3: false,
            stage: Rect::new(0.0, 0.0, 0.0, 0.0),
            frame_rate: 12.0,
            background: [255; 4],
            characters: HashMap::new(),
            root: Arc::new(Timeline { frames: vec![Frame::default()], ..Timeline::default() }),
            exports: HashMap::new(),
            init_scripts: Vec::new(),
        }
    }

    /// A character by the name that it is exported under. Flash ignores upper and lower case here.
    pub fn exported(&self, name: &str) -> Option<u16> {
        let same = |(n, id): (&String, &u16)| n.eq_ignore_ascii_case(name).then_some(*id);
        self.exports.get(name).copied().or_else(|| self.exports.iter().find_map(same))
    }

    /// The font in this movie with a name and style, if its letters are there. The name can also be an exported one.
    pub fn font(&self, face: &str, bold: bool, italic: bool) -> Option<&Arc<Font>> {
        if let Some(Character::Font(f)) = self.exports.get(face).and_then(|id| self.characters.get(id))
            && !f.glyphs.is_empty()
        {
            return Some(f);
        }
        let fits = |f: &&Arc<Font>| f.name.eq_ignore_ascii_case(face) && !f.glyphs.is_empty();
        let mut found: Vec<_> = (self.characters.iter())
            .filter_map(|(id, c)| if let Character::Font(f) = c { Some((id, f)) } else { None })
            .filter(|(_, f)| fits(f))
            .collect();
        found.sort_by_key(|(id, f)| (f.bold != bold, f.italic != italic, **id));
        found.first().map(|(_, f)| *f)
    }
}

/// The lengths of the clips in a file, by their numbers.
fn clip_bytes(mut tags: &[u8]) -> HashMap<u16, usize> {
    const DEFINE_SPRITE: u16 = 39;
    let mut out = HashMap::new();
    while let [a, b, rest @ ..] = tags {
        let head = u16::from_le_bytes([*a, *b]);
        let (length, rest) = match (head & 63, rest) {
            (63, [a, b, c, d, rest @ ..]) => (u32::from_le_bytes([*a, *b, *c, *d]) as usize, rest),
            (length, rest) => (length.into(), rest),
        };
        let (body, after) = rest.split_at(length.min(rest.len()));
        if let (DEFINE_SPRITE, [a, b, _, _, inside @ ..]) = (head >> 6, body) {
            out.insert(u16::from_le_bytes([*a, *b]), inside.len());
        }
        tags = after;
    }
    out
}

impl Reader<'_> {
    fn string(&self, s: &swf::SwfStr) -> String {
        s.to_string_lossy(self.encoding)
    }

    fn picture(&mut self, id: u16, bitmap: Bitmap) {
        let bitmap = Arc::new(bitmap);
        self.pictures.insert(id, bitmap.clone());
        self.characters.insert(id, Character::Bitmap(bitmap));
    }

    fn drawing(&mut self, id: u16, drawing: Drawing) {
        self.characters.insert(id, Character::Drawing(Arc::new(drawing)));
    }

    fn font(&mut self, f: &swf::Font) {
        let font = Arc::new(Font::read(f, self.string(f.name)));
        self.fonts.insert(f.id, font.clone());
        self.characters.insert(f.id, Character::Font(font));
    }

    fn timeline(&mut self, tags: &[Tag], count: usize) -> Timeline {
        let mut out = Timeline::default();
        let mut frame = Frame::default();
        let mut stream: Option<Stream> = None;
        for tag in tags {
            match tag {
                Tag::ShowFrame => out.frames.push(std::mem::take(&mut frame)),
                Tag::FrameLabel(l) => {
                    out.labels.entry(self.string(l.label).to_lowercase()).or_insert(out.frames.len());
                }
                Tag::PlaceObject(p) => frame.ops.push(Op::Place(Box::new(place(p, self.encoding)))),
                Tag::RemoveObject(r) => frame.ops.push(Op::Remove(r.depth)),
                Tag::DoAction(data) => frame.ops.push(Op::Script(Arc::from(*data))),
                Tag::DoInitAction { id, action_data } => self.init_scripts.push((*id, Arc::from(*action_data))),
                Tag::StartSound(s) => frame.ops.push(Op::Sound(s.id, Box::new((*s.sound_info).clone()))),
                Tag::SoundStreamHead(h) | Tag::SoundStreamHead2(h) => {
                    let format = h.stream_format.clone();
                    stream = Some(Stream { format, first: 0, data: Vec::new(), parts: Vec::new() });
                }
                Tag::SoundStreamBlock(data) => {
                    if let Some(s) = &mut stream {
                        // An MP3 part starts with its number of samples and how many to skip.
                        let skip = if s.format.compression == swf::AudioCompression::Mp3 { 4 } else { 0 };
                        if s.parts.is_empty() {
                            s.first = out.frames.len();
                        }
                        s.parts.push((out.frames.len(), s.data.len()));
                        s.data.extend(data.get(skip..).unwrap_or_default());
                    }
                }
                _ => self.define(tag),
            }
        }
        out.stream = stream.filter(|s| !s.data.is_empty());
        // The count in the header wins over the number of frames that are there.
        if out.frames.len() < count.max(1) {
            out.frames.resize_with(count.max(1), Frame::default);
        }
        out
    }

    fn define(&mut self, tag: &Tag) {
        match tag {
            Tag::SetBackgroundColor(c) => self.background = [c.r, c.g, c.b, 255],
            Tag::FileAttributes(f) => self.script3 = f.contains(swf::FileAttributes::IS_ACTION_SCRIPT_3),
            Tag::JpegTables(data) => self.tables = data.to_vec(),
            Tag::DefineBits { id, jpeg_data } => {
                let bitmap = Bitmap::file(&self.tables, jpeg_data, &[]);
                self.picture(*id, bitmap);
            }
            Tag::DefineBitsJpeg2 { id, jpeg_data } => self.picture(*id, Bitmap::file(&[], jpeg_data, &[])),
            Tag::DefineBitsJpeg3(b) => self.picture(b.id, Bitmap::file(&[], b.data, b.alpha_data)),
            Tag::DefineBitsLossless(b) => self.picture(b.id, Bitmap::lossless(b)),
            Tag::DefineShape(s) => {
                let drawing = Drawing::read(&s.styles.fill_styles, &s.styles.line_styles, &s.shape, &self.pictures);
                self.drawing(s.id, drawing);
            }
            Tag::DefineMorphShape(m) => {
                let morph = Morph::new((**m).clone(), &self.pictures);
                self.characters.insert(m.id, Character::Morph(Arc::new(morph)));
            }
            Tag::DefineSprite(s) => {
                let mut timeline = self.timeline(&s.tags, s.num_frames.into());
                timeline.bytes = self.clip_bytes.get(&s.id).copied().unwrap_or_default();
                self.characters.insert(s.id, Character::Clip(Arc::new(timeline)));
            }
            Tag::DefineButton(b) | Tag::DefineButton2(b) => {
                self.buttons.insert(b.id, button(b));
            }
            Tag::DefineButtonSound(s) => self.button_sounds.push((**s).clone()),
            Tag::DefineFont(f) => {
                self.old_fonts.insert(f.id, (**f).clone());
                self.old_font(f.id, &[], "", false, false);
            }
            Tag::DefineFontInfo(i) => {
                let (bold, italic) =
                    (i.flags.contains(swf::FontInfoFlag::IS_BOLD), i.flags.contains(swf::FontInfoFlag::IS_ITALIC));
                self.old_font(i.id, &i.code_table, &self.string(i.name), bold, italic);
            }
            Tag::DefineFont2(f) => self.font(f),
            Tag::DefineText(t) | Tag::DefineText2(t) => {
                let label = Label::read(t, |id| self.fonts.get(&id).cloned());
                self.characters.insert(t.id, Character::Label(Arc::new(label)));
            }
            Tag::DefineEditText(t) => {
                let font = t.font_id().and_then(|id| self.fonts.get(&id).cloned());
                self.characters.insert(t.id(), Character::Field(Arc::new(Field::read(t, font, self.encoding))));
            }
            Tag::DefineSound(s) => {
                let sound = Sound { format: s.format.clone(), samples: s.num_samples, data: s.data.to_vec() };
                self.characters.insert(s.id, Character::Sound(Arc::new(sound)));
            }
            Tag::ExportAssets(list) => {
                for e in list {
                    self.exports.insert(self.string(e.name), e.id);
                }
            }
            Tag::SymbolClass(list) => {
                for s in list {
                    self.exports.insert(self.string(s.class_name), s.id);
                }
            }
            Tag::ImportAssets { url, imports } => {
                let Some(other) = (self.library)(&self.string(url).replace('\\', "/")) else { return };
                for i in imports {
                    let found = other.exports.get(&self.string(i.name)).and_then(|id| other.characters.get(id));
                    let Some(character) = found else { continue };
                    match character {
                        Character::Font(f) => _ = self.fonts.insert(i.id, f.clone()),
                        Character::Bitmap(b) => _ = self.pictures.insert(i.id, b.clone()),
                        _ => {}
                    }
                    self.characters.insert(i.id, character.clone());
                    let name = self.string(i.name);
                    self.exports.insert(name, i.id);
                }
            }
            _ => {}
        }
    }

    fn old_font(&mut self, id: u16, codes: &[u16], name: &str, bold: bool, italic: bool) {
        let Some(old) = self.old_fonts.get(&id) else { return };
        let glyph = |(i, records): (usize, &Vec<swf::ShapeRecord>)| {
            let drawing = Drawing::read(&[swf::FillStyle::Color(swf::Color::WHITE)], &[], records, &HashMap::new());
            crate::Glyph { code: codes.get(i).copied().unwrap_or(0), advance: 0.0, drawing: Arc::new(drawing) }
        };
        let glyphs = old.glyphs.iter().enumerate().map(glyph).collect();
        let mut font = Font::new(name.to_string(), 20.0 / 1024.0, glyphs);
        (font.bold, font.italic) = (bold, italic);
        let font = Arc::new(font);
        self.fonts.insert(id, font.clone());
        self.characters.insert(id, Character::Font(font));
    }
}

fn place(p: &swf::PlaceObject, encoding: &'static swf::Encoding) -> Place {
    let (character, moves) = match p.action {
        swf::PlaceObjectAction::Place(id) => (Some(id), false),
        swf::PlaceObjectAction::Modify => (None, true),
        swf::PlaceObjectAction::Replace(id) => (Some(id), true),
    };
    Place {
        depth: p.depth,
        character,
        moves,
        matrix: p.matrix.as_ref().map(Matrix::from),
        tint: p.color_transform.as_ref().map(Tint::from),
        ratio: p.ratio,
        name: p.name.map(|n| n.to_string_lossy(encoding).into()),
        clip_depth: p.clip_depth,
        filters: p.filters.as_ref().map(|f| f.clone().into()),
        blend: p.blend_mode,
        visible: p.is_visible,
        events: (p.clip_actions.iter().flatten())
            .map(|a| Event { on: a.events, key: a.key_code, script: Arc::from(a.action_data) })
            .collect(),
    }
}

fn button(b: &swf::Button) -> Button {
    Button {
        records: (b.records.iter())
            .map(|r| ButtonRecord {
                states: r.states,
                character: r.id,
                depth: r.depth,
                matrix: Matrix::from(&r.matrix),
                tint: Tint::from(&r.color_transform),
                filters: r.filters.clone().into(),
                blend: r.blend_mode,
            })
            .collect(),
        actions: b.actions.iter().map(|a| (a.conditions, Arc::from(a.action_data))).collect(),
        sounds: [const { None }; 4],
    }
}
