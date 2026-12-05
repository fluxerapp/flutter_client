Fluxer Oxygen for Linux: third-party native libraries

The AppImage carries native libraries next to the app in usr/bin/lib. This
directory (usr/bin/licenses in the AppImage) holds their license texts and the
information needed to get and rebuild their source code. The licenses of the
Dart and Flutter code are shown in the app (Settings, Licenses).

wpewebkit/
  WPE WebKit, built from the upstream release tarball with relocatable.patch
  applied. The patch changes WebKitWebContext.cpp (LGPL-2-or-later),
  BubblewrapLauncher.cpp (LGPL-2.1-or-later) and two BSD-licensed files so the
  installed tree can be moved. build.sh is the exact recipe: tarball URL and
  SHA-256, compiler and CMake options. Source/ holds the upstream license
  files: WebCore and JavaScriptCore are LGPL-2-or-later and LGPL-2.1-or-later,
  most of the rest is BSD-2-Clause (LICENSE-APPLE), plus the third-party
  licenses next to their code.

libmpv/
  libmpv built from mpv with -Dgpl=false (LGPL-2.1-or-later), linked with
  FFmpeg built with --enable-version3 (LGPL-3.0-or-later; the shared
  libav*.so and libsw*.so libraries), and statically with libplacebo
  (LGPL-2.1-or-later), dav1d (BSD-2-Clause) and libxml2 (MIT). build.sh is the
  exact recipe; checksums.txt has the SHA-256 of the mpv, FFmpeg and libxml2
  tarballs; dav1d and libplacebo are git tags whose commits build.sh checks;
  mpv_configure.txt and ffmpeg_configure.txt are the configure lines used.
  licenses/ holds the upstream license files.

ubuntu/
  Unmodified Ubuntu 22.04 (jammy) libraries, including GStreamer's opusparse
  plugin (lib/gstreamer-1.0/libgstopusparse.so, gstreamer1.0-plugins-bad).
  packages.txt lists each bundled file with its binary package, source
  package and version; <package>/copyright is that package's Debian copyright
  file. The source of each version is published by Ubuntu at
  https://launchpad.net/ubuntu/+source/<source package>/<version>.

common-licenses/
  The full license texts the copyright files refer to (from Ubuntu's
  base-files), among them LGPL-2, LGPL-2.1, LGPL-3 and GPL-3.

The LGPL libraries are separate shared objects in usr/bin/lib, found through
the RUNPATH $ORIGIN. To use a modified version, extract the AppImage with
--appimage-extract, replace the library with a compatible build and run
squashfs-root/AppRun.

To get the complete corresponding source code of these libraries on physical
media, email legal@fluxer.com.
