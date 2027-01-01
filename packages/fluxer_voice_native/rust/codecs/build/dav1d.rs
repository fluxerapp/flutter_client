// SPDX-License-Identifier: AGPL-3.0-or-later

use std::fs;
use std::path::{Path, PathBuf};

use super::Target;

const VERSION: &str = "dav1d-1.5.4";
const CLANG_ATOMICS: &str = "#if defined(__clang__) && __has_include_next(<stdatomic.h>)";
const ARM_ASSEMBLY: [&str; 11] = [
    "itx",
    "looprestoration_common",
    "msac",
    "refmvs",
    "cdef",
    "filmgrain",
    "ipred",
    "loopfilter",
    "looprestoration",
    "mc",
    "mc_dotprod",
];

pub fn build(target: &Target) {
    let source = target.unpack(VERSION);
    let generated = target.out.join("dav1d-config");
    fs::create_dir_all(&generated).expect("the dav1d configuration folder");
    let assembles = !(target.windows && target.arm64);
    let write = |name: &str, content: String| {
        fs::write(generated.join(name), content).expect("the dav1d configuration");
    };
    write("config.h", config(target, assembles));
    write("config.asm", assembly_config(target));
    write(
        "vcs_version.h",
        format!("#define DAV1D_VERSION \"{VERSION}\"\n"),
    );

    let code = source.join("src");
    let include = source.join("include");
    let msvc = include.join("compat/msvc");
    let mut includes = vec![generated.as_path(), source.as_path(), include.as_path()];
    if target.msvc {
        let atomics = msvc.join("stdatomic.h");
        let content = fs::read_to_string(&atomics).expect("the dav1d atomics header");
        assert!(
            content.contains(CLANG_ATOMICS),
            "the dav1d atomics header changed"
        );
        fs::write(
            &atomics,
            content.replace(CLANG_ATOMICS, "#if defined(__clang__)"),
        )
        .expect("the dav1d atomics header");
        includes.push(&msvc);
    }
    let compiler = || {
        let mut build = target.compiler();
        build.includes(&includes).define("_GNU_SOURCE", None);
        for flag in ["-std=c11", "-ffast-math", "-fomit-frame-pointer"] {
            build.flag_if_supported(flag);
        }
        build
    };
    let mut library = compiler();
    library.file(target.codecs.join("shim/dav1d.c"));
    let mut templates = compiler();
    templates.define("BITDEPTH", "8");
    for path in files(&code, ".c") {
        if path.to_string_lossy().ends_with("_tmpl.c") {
            templates.file(path);
        } else {
            library.file(path);
        }
    }
    if target.windows {
        library.file(code.join("win32/thread.c"));
    }
    if assembles && target.arm64 {
        library.file(code.join("arm/cpu.c"));
        for name in ARM_ASSEMBLY {
            library.file(code.join(format!("arm/64/{name}.S")));
        }
    } else if assembles {
        library.file(code.join("x86/cpu.c"));
        for path in files(&code.join("x86"), ".asm") {
            let name = path.to_string_lossy();
            if !name.contains("16_") && !name.ends_with("_common.asm") {
                library.object(target.assemble(&path, &[&generated, &code], &[]));
            }
        }
    }
    library.objects(templates.compile_intermediates());
    library.compile("fluxer_dav1d");
}

fn files(folder: &Path, suffix: &str) -> Vec<PathBuf> {
    let mut files: Vec<PathBuf> = fs::read_dir(folder)
        .expect("a dav1d source folder")
        .filter_map(|entry| Some(entry.ok()?.path()))
        .filter(|path| path.to_string_lossy().ends_with(suffix))
        .collect();
    files.sort();
    files
}

fn config(target: &Target, assembles: bool) -> String {
    let unix = !target.windows;
    let linux = unix && !target.apple;
    let arm_assembly = assembles && target.arm64;
    let flags = [
        ("ARCH_AARCH64", target.arm64),
        ("ARCH_ARM", false),
        ("ARCH_LOONGARCH", false),
        ("ARCH_LOONGARCH32", false),
        ("ARCH_LOONGARCH64", false),
        ("ARCH_PPC64LE", false),
        ("ARCH_RISCV", false),
        ("ARCH_RV32", false),
        ("ARCH_RV64", false),
        ("ARCH_X86", !target.arm64),
        ("ARCH_X86_32", false),
        ("ARCH_X86_64", !target.arm64),
        ("CONFIG_16BPC", false),
        ("CONFIG_8BPC", true),
        ("CONFIG_LOG", false),
        ("ENDIANNESS_BIG", false),
        ("HAVE_ALIGNED_ALLOC", false),
        ("HAVE_ASM", assembles),
        ("HAVE_AS_ARCHEXT_DOTPROD_DIRECTIVE", arm_assembly),
        ("HAVE_AS_ARCHEXT_I8MM_DIRECTIVE", false),
        ("HAVE_AS_ARCHEXT_SVE2_DIRECTIVE", false),
        ("HAVE_AS_ARCHEXT_SVE_DIRECTIVE", false),
        ("HAVE_AS_ARCH_DIRECTIVE", arm_assembly),
        ("HAVE_AS_FUNC", arm_assembly && linux),
        ("HAVE_C11_GENERIC", true),
        ("HAVE_CLOCK_GETTIME", unix),
        ("HAVE_DLSYM", linux),
        ("HAVE_DOTPROD", arm_assembly),
        ("HAVE_ELF_AUX_INFO", false),
        ("HAVE_GETAUXVAL", linux),
        ("HAVE_I8MM", false),
        ("HAVE_IO_H", target.windows),
        ("HAVE_MEMALIGN", false),
        ("HAVE_POSIX_MEMALIGN", unix),
        ("HAVE_PTHREAD_GETAFFINITY_NP", linux),
        ("HAVE_PTHREAD_NP_H", false),
        ("HAVE_PTHREAD_SETAFFINITY_NP", linux),
        ("HAVE_PTHREAD_SETNAME_NP", unix),
        ("HAVE_PTHREAD_SET_NAME_NP", false),
        ("HAVE_SIGACTION", unix),
        ("HAVE_SVE2", false),
        ("HAVE_SYS_TYPES_H", true),
        ("HAVE_UNISTD_H", unix),
        ("TRIM_DSP_FUNCTIONS", true),
    ];
    let mut config: String = flags
        .iter()
        .map(|(name, value)| format!("#define {name} {}\n", u8::from(*value)))
        .collect();
    config.push_str("#define AS_ARCH_LEVEL armv8.2-a\n#define PIC 3\n");
    if target.apple {
        config.push_str("#define PREFIX 1\n");
    }
    if target.windows {
        config.push_str("#define _WIN32_WINNT 0x0601\n#define UNICODE 1\n#define _UNICODE 1\n");
        config.push_str("#define _CRT_DECLARE_NONSTDC_NAMES 1\n");
    }
    config
}

fn assembly_config(target: &Target) -> String {
    let mut config = String::from(
        "%define private_prefix dav1d\n%define ARCH_X86_64 1\n%define ARCH_X86_32 0\n\
         %define PIC 1\n%define STACK_ALIGNMENT 16\n%define FORCE_VEX_ENCODING 0\n",
    );
    if target.apple {
        config.push_str("%define PREFIX 1\n");
    }
    config
}
