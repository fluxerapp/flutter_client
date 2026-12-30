// SPDX-License-Identifier: AGPL-3.0-or-later

use std::env;
use std::path::PathBuf;

use super::Target;

const VARIABLE: &str = "FLUXER_FFMPEG_DIR";

pub fn build(target: &Target) {
    println!("cargo:rerun-if-env-changed={VARIABLE}");
    let prefix = env::var_os(VARIABLE)
        .map(PathBuf::from)
        .unwrap_or_else(|| panic!("{VARIABLE} must name what codecs/build/ffmpeg.sh installed"));
    target
        .compiler()
        .include(prefix.join("include"))
        .file(target.codecs.join("shim/hardware.c"))
        .compile("fluxer_hardware");
    println!(
        "cargo:rustc-link-search=native={}",
        prefix.join("lib").display()
    );
    for library in ["avcodec", "avutil", "fluxer-va"] {
        println!("cargo:rustc-link-lib=static={library}");
    }
    for library in ["dl", "m", "pthread"] {
        println!("cargo:rustc-link-lib={library}");
    }
    println!("cargo:rustc-cdylib-link-arg=-Wl,-Bsymbolic");
}
