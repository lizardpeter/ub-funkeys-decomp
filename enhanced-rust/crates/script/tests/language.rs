//! Runs `language.as`, which checks itself.
use funkeys_movie::{Frame, Movie, Op, Timeline};
use funkeys_script::{Setup, Vm};
use std::sync::Arc;

fn run(script: &[u8]) -> Vm {
    let frame = Frame { ops: vec![Op::Script(script.into())] };
    let root = Arc::new(Timeline { frames: vec![frame], ..Timeline::default() });
    let setup = Setup {
        fallback: Arc::new(|_| None),
        reader: Box::new(|_| Err("no files here".into())),
        now: 1.2e12,
        zone: -300.0,
        seed: 1,
    };
    Vm::new(Movie { root, ..Movie::empty() }, "test.swf", setup)
}

#[test]
fn the_language_works() {
    let mut vm = run(include_bytes!("language.bin"));
    vm.update(500.0);
    let wrong: Vec<_> = vm.log.iter().filter(|l| !l.starts_with("DONE")).collect();
    assert!(wrong.is_empty(), "{wrong:#?}");
    assert_eq!(vm.log.back().map(String::as_str), Some("DONE 82"));
}

#[test]
fn a_script_without_end_is_stopped_and_the_rest_goes_on() {
    // a jump to itself
    let mut vm = run(&[0x99, 2, 0, 0xFB, 0xFF, 0]);
    assert_eq!(vm.errors, 1);
    vm.update(1000.0);
    assert_eq!(vm.errors, 1);
}
