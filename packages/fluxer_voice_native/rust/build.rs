// SPDX-License-Identifier: AGPL-3.0-or-later

#[path = "codecs/build/mod.rs"]
mod codecs;

fn main() {
    println!("cargo:rerun-if-changed=build.rs");
    println!("cargo:rerun-if-changed=codecs/build");
    println!("cargo:rerun-if-changed=codecs/shim");
    println!("cargo:rerun-if-env-changed=NASM");
    if std::env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("android") {
        println!("cargo:rustc-link-arg-cdylib=-Wl,--wrap=AAudioStreamBuilder_openStream");
        println!("cargo:rustc-link-arg-cdylib=-Wl,--wrap=AAudioStream_close");
    } else {
        codecs::build();
    }
}
