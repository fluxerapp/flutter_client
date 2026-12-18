<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/fluxerapp/fluxer/main/fluxer_static/marketing/branding/logo-white.svg">
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/fluxerapp/fluxer/main/fluxer_static/marketing/branding/logo-color.svg">
    <img alt="Fluxer" src="https://raw.githubusercontent.com/fluxerapp/fluxer/main/fluxer_static/marketing/branding/logo-color.svg" width="320">
  </picture>
</p>

<p align="center">
  The Fluxer app for iOS and Android, built with Flutter.
</p>

<p align="center">
  <a href="https://fluxer.com/download">Download</a> ·
  <a href="https://fluxer.com/roadmap">Roadmap</a> ·
  <a href="https://feedback.fluxer.com">Feedback</a> ·
  <a href="https://weblate.fluxer.tools/projects/flutter-client/">Translate</a> ·
  <a href="./CONTRIBUTING.md">Contributing</a> ·
  <a href="https://fluxer.com/donate">Donate</a>
</p>

<p align="center"><sub>Looking for the API, the web and desktop apps or self-hosting? They are in <a href="https://github.com/fluxerapp/fluxer">fluxerapp/fluxer</a>.</sub></p>

Fluxer is a free and open source chat app with voice and video for friends,
groups and communities. This repository has the code of its iOS and Android app.
The API, the web app and the Electron desktop app are in
[fluxerapp/fluxer](https://github.com/fluxerapp/fluxer).

> [!NOTE]
> The same code also builds [Fluxer Oxygen](https://fluxer.com/help/fluxer-oxygen),
> our desktop app for people who want one without Electron. It isn't ready for
> everyday use, and the open canary builds below will have bugs. We aren't taking
> bug reports for it yet.

## Download

| Platform | Get it |
| --- | --- |
| iOS | [App Store](https://apps.apple.com/app/id6761338365) |
| Android | [Google Play](https://play.google.com/store/apps/details?id=com.fluxer) · [APK or Obtainium](https://fluxer.com/download/android) |
| Windows x64, Fluxer Oxygen canary | [Installer](https://pkgs.fluxer.com/oxygen/latest/windows) · [Portable](https://pkgs.fluxer.com/oxygen/latest/windows-portable) |
| macOS on Apple silicon, Fluxer Oxygen canary | [Installer](https://pkgs.fluxer.com/oxygen/latest/macos) · [Portable](https://pkgs.fluxer.com/oxygen/latest/macos-portable) |
| Linux x64, Fluxer Oxygen canary | [AppImage](https://pkgs.fluxer.com/oxygen/latest/linux-appimage) · [Flatpak](https://pkgs.fluxer.com/oxygen/latest/linux-flatpakref) |

The APKs on [GitHub releases](https://github.com/fluxerapp/flutter_client/releases)
come in two kinds. Pick `stablefcm` for phones with Google Play services, or
`stableoss` for phones without them, such as GrapheneOS, and set up
[UnifiedPush](https://unifiedpush.org) for notifications. Every APK on GitHub is
signed with the certificate that has this SHA-256 fingerprint.

```
91:E4:98:E1:B8:A6:C8:BA:99:41:5E:DB:29:78:29:6B:6C:58:BA:A5:E2:D2:A6:49:CE:C6:2D:A7:A8:29:C7:BC
```

The Google Play version is signed with Google's key
(`2D:DE:2A:9D:3D:13:7C:17:87:31:3D:D8:BB:61:F4:59:3C:2A:97:18:05:B3:ED:F6:B8:39:B0:AA:D2:E7:76:C9`),
so one can't update the other.

## Build from source

You need Flutter 3.50.2 on the stable channel, which is what CI uses, and
[rustup](https://rustup.rs) with the stable toolchain. A build hook compiles the
Rust markdown parser from the `fluxer` submodule.

```sh
git clone --recurse-submodules https://github.com/fluxerapp/flutter_client.git
cd flutter_client
flutter config --enable-native-assets
rustup target add aarch64-linux-android armv7-linux-androideabi x86_64-linux-android
bash tool/install_hooks.sh
dart tool/configure_build.dart && flutter pub get
dart run build_runner build
tool/dev.sh unifiedpush
```

The last command runs the canary app on Android without Firebase.
[CONTRIBUTING.md](./CONTRIBUTING.md) has the iOS, desktop and release builds and
the other build profiles.

## Contributing

For now we accept fixes for bugs reported on
[feedback.fluxer.com](https://feedback.fluxer.com). Ask in
[Fluxer Labs](https://fluxer.gg/fluxer-labs), our community on Fluxer, and we'll
give you access to open a pull request against `canary`. Every commit needs a DCO
sign-off and a cryptographic signature. Read [CONTRIBUTING.md](./CONTRIBUTING.md)
before you start.

You can translate the app on
[Weblate](https://weblate.fluxer.tools/projects/flutter-client/) without a pull
request. Bug reports and feature requests go to
[feedback.fluxer.com](https://feedback.fluxer.com), since GitHub Issues are closed.

## Security, licence and trademarks

Report security problems privately through
[fluxer.com/security](https://fluxer.com/security), never in public.

The app is licensed under the [GNU AGPLv3](./LICENSE), with an
[additional permission](./LICENSE-APPSTORE-EXCEPTION) under section 7 that lets
it be distributed through app stores such as the App Store and Google Play.

The [name and marks policy](https://fluxer.com/governance#name-and-marks) sets out
how you can use the Fluxer name and logo.
