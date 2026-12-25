//! Reads and plays every movie of the original game.
use funkeys_movie::{Character, Movie, Node, Stage};
use std::{
    path::{Path, PathBuf},
    sync::Arc,
};

fn movies(at: &Path, out: &mut Vec<PathBuf>) {
    for e in std::fs::read_dir(at).expect("the originals").flatten() {
        if e.path().is_dir() {
            movies(&e.path(), out);
        } else if e.path().extension().is_some_and(|x| x.eq_ignore_ascii_case("swf")) {
            out.push(e.path());
        }
    }
}

fn finite(nodes: &[Node]) -> bool {
    nodes.iter().all(|n| match n {
        Node::Draw { matrix, tint, .. } => matrix.0.iter().chain(&tint.mul).chain(&tint.add).all(|v| v.is_finite()),
        Node::Mask { mask, content } => finite(mask) && finite(content),
        Node::Layer { content, .. } => finite(content),
    })
}

#[test]
fn every_movie_reads_decodes_and_plays() {
    let mut files = Vec::new();
    movies(Path::new(concat!(env!("CARGO_MANIFEST_DIR"), "/../../../originals/v5/RadicaGame")), &mut files);
    assert_eq!(files.len(), 2212);
    let mut wrong = Vec::new();
    for f in &files {
        let movie = match Movie::read(&std::fs::read(f).expect("a file"), &|_| None) {
            Ok(m) => Arc::new(m),
            Err(e) => {
                wrong.push(format!("{}: {e}", f.display()));
                continue;
            }
        };
        for (id, c) in &movie.characters {
            if let Character::Bitmap(b) = c
                && b.decode().is_none()
            {
                wrong.push(format!("{}: picture {id} is damaged", f.display()));
            }
        }
        let mut stage = Stage::new(movie, Arc::new(|_| None));
        for _ in 0..40 {
            stage.tick();
        }
        // back and forth must end where playing does
        let root = stage.root;
        let end = stage.clip(root).map_or(0, |c| c.frame);
        let depths = |s: &Stage| s.clip(root).map(|c| c.children.keys().copied().collect::<Vec<_>>());
        let before = depths(&stage);
        stage.go(root, 0);
        stage.go(root, end);
        if depths(&stage) != before {
            wrong.push(format!("{}: frame {end} differs after a jump", f.display()));
        }
        if !finite(&stage.scene()) {
            wrong.push(format!("{}: a number is not finite", f.display()));
        }
    }
    assert!(wrong.is_empty(), "{}", wrong.join("\n"));
}
