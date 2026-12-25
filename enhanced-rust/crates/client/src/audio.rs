//! Makes the game's sounds heard.
use funkeys_game::{SoundAsked, Source};
use funkeys_movie::swf::AudioCompression;
#[cfg(target_arch = "wasm32")]
use std::sync::Arc;

/// Decoded samples, one channel after the other for each moment.
pub struct Samples {
    pub rate: u32,
    pub channels: u16,
    pub data: Vec<i16>,
}

/// A sound as the players below take it.
enum Form {
    Mp3(Vec<u8>),
    Samples(Samples),
}

fn form(source: &Source) -> Option<Form> {
    Some(match source {
        Source::File(data) => Form::Mp3(data.to_vec()),
        Source::Movie(s) => {
            let (rate, channels) = (s.format.sample_rate.into(), if s.format.is_stereo { 2 } else { 1 });
            match s.format.compression {
                // the first two bytes say how many samples to skip
                AudioCompression::Mp3 => Form::Mp3(s.data.get(2..)?.to_vec()),
                AudioCompression::Adpcm => Form::Samples(Samples { rate, channels, data: adpcm(&s.data, channels.into()) }),
                AudioCompression::Uncompressed | AudioCompression::UncompressedUnknownEndian => {
                    let data = if s.format.is_16_bit {
                        s.data.as_chunks::<2>().0.iter().map(|b| i16::from_le_bytes(*b)).collect()
                    } else {
                        s.data.iter().map(|b| (i16::from(*b) - 128) << 8).collect()
                    };
                    Form::Samples(Samples { rate, channels, data })
                }
                // The game has no others.
                _ => return None,
            }
        }
    })
}

/// Flash's own ADPCM: 2 to 5 bits a sample, in blocks of 4096.
fn adpcm(data: &[u8], channels: usize) -> Vec<i16> {
    const CHANGES: [&[i32]; 4] = [
        &[-1, 2],
        &[-1, -1, 2, 4],
        &[-1, -1, -1, -1, 2, 4, 6, 8],
        &[-1, -1, -1, -1, -1, -1, -1, -1, 1, 2, 4, 6, 8, 10, 13, 16],
    ];
    let steps: Vec<i32> = {
        // the usual table of 89 steps
        let mut out =
            vec![7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 19, 21, 23, 25, 28, 31, 34, 37, 41, 45, 50, 55, 60, 66, 73, 80, 88];
        out.extend([97, 107, 118, 130, 143, 157, 173, 190, 209, 230, 253, 279, 307, 337, 371, 408, 449, 494, 544, 598, 658]);
        out.extend([724, 796, 876, 963, 1060, 1166, 1282, 1411, 1552, 1707, 1878, 2066, 2272, 2499, 2749, 3024, 3327, 3660]);
        out.extend([4026, 4428, 4871, 5358, 5894, 6484, 7132, 7845, 8630, 9493, 10442, 11487, 12635, 13899, 15289, 16818]);
        out.extend([18500, 20350, 22385, 24623, 27086, 29794, 32767]);
        out
    };
    let mut at = 0;
    let mut bits = |n: usize| {
        let mut v = 0u32;
        for _ in 0..n {
            v = v << 1 | u32::from(data.get(at / 8)? >> (7 - at % 8) & 1);
            at += 1;
        }
        Some(v)
    };
    let mut out = Vec::new();
    let Some(size) = bits(2).map(|b| b as usize + 2) else { return out };
    let (sign, changes) = (1u32 << (size - 1), CHANGES[size - 2]);
    'blocks: loop {
        let mut now = [(0i32, 0i32); 2];
        for c in now.iter_mut().take(channels) {
            let (Some(value), Some(index)) = (bits(16), bits(6)) else { break 'blocks };
            *c = (i32::from(value as u16 as i16), index as i32);
            out.push(c.0 as i16);
        }
        for _ in 1..4096 {
            for (value, index) in now.iter_mut().take(channels) {
                let Some(code) = bits(size) else { break 'blocks };
                let step = steps[*index as usize];
                let part = (code & (sign - 1)) as i32;
                // half a step is added before the bits that count whole ones
                let change = ((part * 2 + 1) * step) >> (size - 1);
                *value = (*value + if code & sign != 0 { -change } else { change }).clamp(-32768, 32767);
                *index = (*index + changes[part as usize]).clamp(0, 88);
                out.push(*value as i16);
            }
        }
    }
    out.truncate(out.len() / channels * channels);
    out
}

/// Tells two sounds apart by where they are in memory.
#[cfg(target_arch = "wasm32")]
fn key(source: &Source) -> usize {
    match source {
        Source::File(d) => d.as_ptr() as usize,
        Source::Movie(s) => Arc::as_ptr(s) as usize,
    }
}

#[cfg(not(target_arch = "wasm32"))]
pub use native::Audio;
#[cfg(target_arch = "wasm32")]
pub use web::Audio;

#[cfg(not(target_arch = "wasm32"))]
mod native {
    use super::*;
    use rodio::Source as _;
    use std::{
        collections::HashMap,
        io::Cursor,
        num::NonZero,
        sync::{
            Arc,
            atomic::{AtomicU32, Ordering},
        },
        time::Duration,
    };

    type Decoded = Box<dyn rodio::Source + Send>;

    fn open(form: &Form) -> Option<Decoded> {
        match form {
            Form::Mp3(data) => match rodio::Decoder::new(Cursor::new(data.clone())) {
                Ok(d) => Some(Box::new(d)),
                Err(e) => {
                    log::warn!("a sound can't be played: {e}");
                    None
                }
            },
            Form::Samples(s) => {
                let data: Vec<f32> = s.data.iter().map(|v| f32::from(*v) / 32768.0).collect();
                Some(Box::new(rodio::buffer::SamplesBuffer::new(NonZero::new(s.channels)?, NonZero::new(s.rate)?, data)))
            }
        }
    }

    /// Left and right, changed while it plays.
    type Volume = Arc<[AtomicU32; 2]>;

    /// A sound that starts again as often as asked, in stereo.
    struct Voice {
        form: Form,
        from: Duration,
        left: u32,
        now: Decoded,
        volume: Volume,
        /// The right side of the moment that is being played.
        right: Option<f32>,
    }

    impl Voice {
        fn new(form: Form, from: f64, loops: u32, volume: Volume) -> Option<Voice> {
            let from = Duration::from_secs_f64(from);
            let now = Voice::begin(&form, from)?;
            Some(Voice { form, from, left: loops, now, volume, right: None })
        }

        fn begin(form: &Form, from: Duration) -> Option<Decoded> {
            let sound = open(form)?;
            Some(if from.is_zero() { sound } else { Box::new(sound.skip_duration(from)) })
        }

        fn sample(&mut self) -> Option<f32> {
            loop {
                if let Some(v) = self.now.next() {
                    return Some(v);
                }
                self.left = self.left.checked_sub(1).filter(|l| *l > 0)?;
                self.now = Voice::begin(&self.form, self.from)?;
            }
        }
    }

    impl Iterator for Voice {
        type Item = f32;

        fn next(&mut self) -> Option<f32> {
            let level = |i: usize| f32::from_bits(self.volume[i].load(Ordering::Relaxed));
            if let Some(right) = self.right.take() {
                return Some(right * level(1));
            }
            let loud = level(0);
            let left = self.sample()?;
            self.right = Some(if self.now.channels().get() > 1 { self.sample()? } else { left });
            Some(left * loud)
        }
    }

    impl rodio::Source for Voice {
        fn current_span_len(&self) -> Option<usize> {
            None
        }
        fn channels(&self) -> rodio::ChannelCount {
            const { NonZero::new(2).unwrap() }
        }
        fn sample_rate(&self) -> rodio::SampleRate {
            self.now.sample_rate()
        }
        fn total_duration(&self) -> Option<Duration> {
            None
        }
    }

    pub struct Audio {
        /// None without a sound card.
        sink: Option<rodio::MixerDeviceSink>,
        voices: HashMap<u32, (rodio::Player, Volume)>,
    }

    impl Default for Audio {
        fn default() -> Self {
            let sink = rodio::DeviceSinkBuilder::open_default_sink();
            let mut sink = sink.inspect_err(|e| log::warn!("no sound: {e}")).ok();
            if let Some(s) = &mut sink {
                s.log_on_drop(false);
            }
            Audio { sink, voices: HashMap::new() }
        }
    }

    impl Audio {
        pub fn play(&mut self, asked: SoundAsked) {
            let Some(sink) = &self.sink else { return };
            match asked {
                SoundAsked::Start { voice, source, from, loops, volume } => {
                    self.voices.retain(|_, (p, _)| !p.empty());
                    let volume: Volume = Arc::new(volume.map(|v| AtomicU32::new(v.to_bits())));
                    if let Some(sound) = form(&source).and_then(|f| Voice::new(f, from, loops, volume.clone())) {
                        let player = rodio::Player::connect_new(sink.mixer());
                        player.append(sound);
                        self.voices.insert(voice, (player, volume));
                    }
                }
                SoundAsked::Volume(voice, to) => {
                    if let Some((_, volume)) = self.voices.get(&voice) {
                        volume.iter().zip(to).for_each(|(v, to)| v.store(to.to_bits(), Ordering::Relaxed));
                    }
                }
                // It stops when it is dropped.
                SoundAsked::Stop(voice) => _ = self.voices.remove(&voice),
            }
        }

        /// Browsers let a page make sound only after a click.
        pub fn wake(&self) {}
    }

    #[cfg(test)]
    mod tests {
        use super::*;

        #[test]
        fn a_voice_repeats_and_keeps_its_sides_apart() {
            let form = Form::Samples(Samples { rate: 44100, channels: 1, data: vec![16384, -16384] });
            let volume: Volume = Arc::new([1.0f32, 0.5].map(|v| AtomicU32::new(v.to_bits())));
            let got: Vec<f32> = Voice::new(form, 0.0, 2, volume).unwrap().collect();
            assert_eq!(got, [0.5, 0.25, -0.5, -0.25, 0.5, 0.25, -0.5, -0.25]);
        }
    }
}

#[cfg(target_arch = "wasm32")]
mod web {
    use super::*;
    use std::{cell::RefCell, collections::HashMap, rc::Rc};
    use wasm_bindgen::{JsCast, JsValue};
    use wasm_bindgen_futures::JsFuture;
    use web_sys::{AudioBuffer, AudioBufferSourceNode, AudioContext, GainNode};

    struct Voice {
        /// None while the browser still decodes it.
        node: Option<AudioBufferSourceNode>,
        sides: [GainNode; 2],
    }

    #[derive(Default)]
    struct State {
        voices: HashMap<u32, Voice>,
        /// Decoded sounds, with what they were decoded from so that it stays in its place in memory.
        ready: HashMap<usize, (Source, AudioBuffer)>,
    }

    pub struct Audio {
        context: Option<AudioContext>,
        state: Rc<RefCell<State>>,
    }

    impl Default for Audio {
        fn default() -> Self {
            Audio { context: AudioContext::new().ok(), state: Rc::default() }
        }
    }

    async fn decode(context: &AudioContext, source: &Source) -> Result<AudioBuffer, JsValue> {
        match form(source).ok_or("an unknown kind of sound")? {
            Form::Mp3(data) => {
                let data = js_sys::Uint8Array::from(&data[..]);
                Ok(JsFuture::from(context.decode_audio_data(&data.buffer().unchecked_into())?).await?.unchecked_into())
            }
            Form::Samples(s) => {
                let each = usize::from(s.channels);
                let count = (s.data.len() / each).max(1) as u32;
                let buffer = context.create_buffer(s.channels.into(), count, s.rate as f32)?;
                for c in 0..each {
                    let side: Vec<f32> = s.data.iter().skip(c).step_by(each).map(|v| f32::from(*v) / 32768.0).collect();
                    buffer.copy_to_channel(&side, c as i32)?;
                }
                Ok(buffer)
            }
        }
    }

    /// Two volumes, one for each side.
    fn sides(context: &AudioContext, volume: [f32; 2]) -> Result<(GainNode, [GainNode; 2]), JsValue> {
        // also a sound with one channel goes to both sides
        let start = context.create_gain()?;
        start.set_channel_count(2);
        start.set_channel_count_mode(web_sys::ChannelCountMode::Explicit);
        let split = context.create_channel_splitter_with_number_of_outputs(2)?;
        let join = context.create_channel_merger_with_number_of_inputs(2)?;
        start.connect_with_audio_node(&split)?;
        let mut out = Vec::new();
        for (i, v) in volume.into_iter().enumerate() {
            let gain = context.create_gain()?;
            gain.gain().set_value(v);
            split.connect_with_audio_node_and_output(&gain, i as u32)?;
            gain.connect_with_audio_node_and_output_and_input(&join, 0, i as u32)?;
            out.push(gain);
        }
        join.connect_with_audio_node(&context.destination())?;
        let [Some(left), Some(right)] = [out.first(), out.get(1)] else { return Err("no sides".into()) };
        Ok((start, [left.clone(), right.clone()]))
    }

    impl Audio {
        pub fn play(&mut self, asked: SoundAsked) {
            let Some(context) = &self.context else { return };
            match asked {
                SoundAsked::Start { voice, source, from, loops, volume } => {
                    let Ok((start, sides)) = sides(context, volume) else { return };
                    self.state.borrow_mut().voices.insert(voice, Voice { node: None, sides });
                    let (context, state) = (context.clone(), self.state.clone());
                    wasm_bindgen_futures::spawn_local(async move {
                        let key = key(&source);
                        let ready = state.borrow().ready.get(&key).map(|(_, b)| b.clone());
                        let buffer = match ready {
                            Some(b) => Ok(b),
                            None => decode(&context, &source).await,
                        };
                        let begin = |buffer: &AudioBuffer| -> Result<AudioBufferSourceNode, JsValue> {
                            let node = context.create_buffer_source()?;
                            node.set_buffer(Some(buffer));
                            node.connect_with_audio_node(&start)?;
                            let long = (buffer.duration() - from).max(0.0) * f64::from(loops);
                            node.set_loop(loops > 1);
                            node.set_loop_start(from);
                            node.start_with_when_and_grain_offset_and_grain_duration(0.0, from, long)?;
                            Ok(node)
                        };
                        let mut state = state.borrow_mut();
                        // it may have been stopped in the meantime
                        let Some(v) = state.voices.get_mut(&voice) else { return };
                        match buffer.and_then(|b| begin(&b).map(|n| (b, n))) {
                            Ok((buffer, node)) => {
                                v.node = Some(node);
                                // music is long and rarely comes twice
                                if buffer.duration() < 15.0 {
                                    if state.ready.len() > 60 {
                                        state.ready.clear();
                                    }
                                    state.ready.insert(key, (source, buffer));
                                }
                            }
                            Err(e) => log::warn!("a sound can't be played: {e:?}"),
                        }
                    });
                }
                SoundAsked::Volume(voice, to) => {
                    if let Some(v) = self.state.borrow().voices.get(&voice) {
                        v.sides.iter().zip(to).for_each(|(s, to)| s.gain().set_value(to));
                    }
                }
                SoundAsked::Stop(voice) => {
                    let voice = self.state.borrow_mut().voices.remove(&voice);
                    if let Some(node) = voice.and_then(|v| v.node) {
                        let _ = web_sys::AudioScheduledSourceNode::stop(&node);
                        let _ = node.disconnect();
                    }
                }
            }
        }

        /// Browsers let a page make sound only after a click.
        pub fn wake(&self) {
            if let Some(c) = self.context.as_ref().filter(|c| c.state() == web_sys::AudioContextState::Suspended) {
                let _ = c.resume();
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_sound_of_the_original_has_the_length_it_says() {
        let folder = concat!(env!("CARGO_MANIFEST_DIR"), "/../../../originals/v5/RadicaGame/");
        let mut kinds = std::collections::BTreeMap::new();
        for name in funkeys_game::originals::names() {
            // a tenth of the movies is enough, and has every kind
            if !name.ends_with(".swf") || !name.len().is_multiple_of(7) {
                continue;
            }
            let file = std::fs::read(format!("{folder}{name}")).unwrap();
            let movie = funkeys_movie::Movie::read(&file, &|_| None).unwrap();
            for c in movie.characters.values() {
                let funkeys_movie::Character::Sound(s) = c else { continue };
                let form = form(&Source::Movie(s.clone())).unwrap();
                if let Form::Samples(samples) = form {
                    let count = samples.data.len() / usize::from(samples.channels);
                    // the last byte can hold a few samples more than there are
                    assert!((0..8).contains(&(count as i64 - i64::from(s.samples))), "{name}: {count} and {}", s.samples);
                }
                *kinds.entry(format!("{:?}", s.format.compression)).or_insert(0) += 1;
            }
        }
        assert!(kinds.contains_key("Mp3") && kinds.contains_key("Adpcm"), "{kinds:?}");
    }
}
