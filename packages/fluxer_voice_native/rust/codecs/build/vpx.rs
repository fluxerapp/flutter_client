// SPDX-License-Identifier: AGPL-3.0-or-later

use std::fs;
use std::path::Path;

use super::Target;

const VERSION: &str = "libvpx-1.17.0";
const LEVELS: [(&str, &[&str], &str); 6] = [
    ("_sse2", &["-msse2"], ""),
    ("_ssse3", &["-mssse3"], ""),
    ("_sse4", &["-msse4.1"], ""),
    ("_sse41", &["-msse4.1"], ""),
    ("_avx", &["-mavx"], "/arch:AVX"),
    ("_avx2", &["-mavx2"], "/arch:AVX2"),
];

pub fn build(target: &Target) {
    let source = target.unpack(VERSION);
    let config = target
        .codecs
        .join("vpx")
        .join(if target.arm64 { "arm64" } else { "x86_64" });
    println!("cargo:rerun-if-changed={}", config.display());
    let listed = fs::read_to_string(config.join("sources.txt")).expect("the libvpx source list");
    let includes = [config.as_path(), source.as_path()];
    let compiler = || {
        let mut build = target.compiler();
        build
            .includes(includes)
            .flag_if_supported("-ffp-contract=off");
        build
    };
    let mut library = compiler();
    library.file(target.codecs.join("shim/vpx.c"));
    let mut groups: Vec<cc::Build> = LEVELS
        .iter()
        .map(|(_, unix, msvc)| {
            let mut build = compiler();
            if !target.msvc {
                build.flags(*unix);
            } else if !msvc.is_empty() {
                build.flag(msvc);
            }
            build
        })
        .collect();
    let mut used = [false; LEVELS.len()];
    for line in listed.lines() {
        let path = source.join(line);
        if line.ends_with(".asm") {
            library.object(target.assemble(&path, &includes, &["-DPIC"]));
            continue;
        }
        let level = (!target.arm64).then(|| level(&path)).flatten();
        match level {
            Some(level) => {
                groups[level].file(path);
                used[level] = true;
            }
            None => {
                library.file(path);
            }
        }
    }
    for (group, _) in groups.iter().zip(used).filter(|(_, used)| *used) {
        library.objects(group.compile_intermediates());
    }
    library.compile("fluxer_vpx");
}

fn level(path: &Path) -> Option<usize> {
    let stem = path.file_stem()?.to_str()?;
    LEVELS
        .iter()
        .position(|(suffix, ..)| stem.ends_with(suffix))
}
