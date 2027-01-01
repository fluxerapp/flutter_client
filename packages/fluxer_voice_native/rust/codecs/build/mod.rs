// SPDX-License-Identifier: AGPL-3.0-or-later

mod dav1d;
mod ffmpeg;
mod vpx;

use std::env;
use std::fs::{self, File};
use std::path::{Path, PathBuf};
use std::process::Command;

use flate2::read::GzDecoder;

pub fn build() {
    let target = Target::from_env();
    if enabled("VPX") {
        vpx::build(&target);
    }
    if enabled("DAV1D") {
        dav1d::build(&target);
    }
    if enabled("FFMPEG") {
        ffmpeg::build(&target);
    }
}

fn enabled(feature: &str) -> bool {
    env::var_os(format!("CARGO_FEATURE_{feature}")).is_some()
}

struct Target {
    arm64: bool,
    apple: bool,
    windows: bool,
    msvc: bool,
    codecs: PathBuf,
    out: PathBuf,
}

impl Target {
    fn from_env() -> Self {
        let read = |name: &str| env::var(name).unwrap_or_default();
        let os = read("CARGO_CFG_TARGET_OS");
        Self {
            arm64: match read("CARGO_CFG_TARGET_ARCH").as_str() {
                "aarch64" => true,
                "x86_64" => false,
                arch => panic!("no software video codecs for {arch}"),
            },
            apple: matches!(os.as_str(), "macos" | "ios"),
            windows: os == "windows",
            msvc: read("CARGO_CFG_TARGET_ENV") == "msvc",
            codecs: Path::new(&read("CARGO_MANIFEST_DIR")).join("codecs"),
            out: PathBuf::from(read("OUT_DIR")),
        }
    }

    fn unpack(&self, name: &str) -> PathBuf {
        let archive = self.codecs.join(format!("{name}.tar.gz"));
        println!("cargo:rerun-if-changed={}", archive.display());
        let file = File::open(&archive).expect("a codec source archive");
        let source = self.out.join(name);
        if source.exists() {
            fs::remove_dir_all(&source).expect("the old codec sources are removed");
        }
        tar::Archive::new(GzDecoder::new(file))
            .unpack(&self.out)
            .expect("the codec sources unpack");
        source
    }

    fn compiler(&self) -> cc::Build {
        let mut build = cc::Build::new();
        build.warnings(false).opt_level(3).debug(false);
        build
    }

    fn assemble(&self, source: &Path, includes: &[&Path], flags: &[&str]) -> PathBuf {
        let name = source
            .file_stem()
            .expect("an assembly file")
            .to_string_lossy();
        let folder = source
            .parent()
            .and_then(Path::file_name)
            .expect("an assembly folder")
            .to_string_lossy();
        let object = self.out.join(format!("{folder}-{name}.o"));
        let format = match (self.apple, self.windows) {
            (true, _) => "macho64",
            (_, true) => "win64",
            _ => "elf64",
        };
        let nasm = env::var_os("NASM").unwrap_or_else(|| "nasm".into());
        let mut command = Command::new(&nasm);
        command.args(["-f", format]).args(flags);
        for include in includes {
            command.arg(format!("-I{}/", include.display()));
        }
        let status = command.arg("-o").arg(&object).arg(source).status();
        assert!(
            status.is_ok_and(|status| status.success()),
            "{} could not assemble {}; run tool/setup_native_builds.sh",
            nasm.display(),
            source.display()
        );
        object
    }
}
