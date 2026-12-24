<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/fluxerapp/fluxer/main/fluxer_static/marketing/branding/logo-white.svg">
    <img alt="Fluxer" src="https://raw.githubusercontent.com/fluxerapp/fluxer/main/fluxer_static/marketing/branding/logo-color.svg" width="320">
  </picture>
</p>

<h3 align="center">Fluxer Oxygen — Linux Desktop Edition</h3>

> **Linux Desktop Improvements:** This repository extends Fluxer Oxygen with native Linux/Wayland/KDE/PipeWire enhancements, including **DeepFilterNet 3** neural noise suppression, echo-free & per-app PipeWire screen-share audio (with live source switching), a single-dialog Wayland ScreenCast fix, an always-visible KDE StatusNotifierItem tray with status badges, Wayland global shortcuts/Push-to-Talk, Flatpak autostart and file-manager reveal, and Linux RAM optimizations.
>
> See **[LINUX.md](LINUX.md)** for the full feature list, prerequisites, build/install steps, and test commands.

<p align="center">
  <a href="https://fluxer.gg/fluxer-labs"><img alt="Fluxer Labs" src="https://img.shields.io/badge/Fluxer%20Labs-4641D9?style=for-the-badge&logo=data:image/svg%2bxml%3Bbase64,PHN2ZyB3aWR0aD0iNTEyIiBoZWlnaHQ9IjUxMiIgdmlld0JveD0iMCAwIDUxMiA1MTIiIGZpbGw9Im5vbmUiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI%2BCjxwYXRoIGQ9Ik0yNTYgMEMzOTcuMzg1IDAgNTEyIDExNC42MTUgNTEyIDI1NkM1MTIgMzk3LjM4NSAzOTcuMzg1IDUxMiAyNTYgNTEyQzExNC42MTUgNTEyIDAgMzk3LjM4NSAwIDI1NkMwIDExNC42MTUgMTE0LjYxNSAwIDI1NiAwWk0xODcuNTMgMjY2LjA1N0MxNzEuOTg3IDI2Ni4wNTcgMTU3LjIwNiAyNjkuNTYyIDE0My4xODcgMjc2LjU3MUMxMjkuMzIxIDI4My41ODEgMTE4LjA0NCAyOTQuNzgxIDEwOS4zNTkgMzEwLjE3MUMxMDMuNzQzIDMyMC4zIDEwMC4wNDEgMzMyLjU3NCA5OC4yNTI5IDM0Ni45OTNDOTYuNTk4NiAzNjAuMzM0IDEwNy44MjkgMzcxLjIgMTIxLjI3MSAzNzEuMkMxMzUuMDQ5IDM3MS4yIDE0NS4zMzYgMzU5LjYyNiAxNDguNjczIDM0Ni4yNTlDMTUwLjU2NCAzMzguNjggMTUzLjYxMiAzMzIuNjcgMTU3LjgxNSAzMjguMjI5QzE2NS44OTEgMzE5LjY5NSAxNzYuMTAxIDMxNS40MjkgMTg4LjQ0NCAzMTUuNDI5QzE5Ni42NzMgMzE1LjQyOSAyMDQuMjE2IDMxNy40ODYgMjExLjA3MyAzMjEuNkMyMTcuOTMgMzI1LjU2MiAyMjYuODQ0IDMzMi4zNDMgMjM3LjgxNSAzNDEuOTQzQzI1NC41NzcgMzU2LjcyNCAyNjkuMzU5IDM2Ny40NjcgMjgyLjE1OSAzNzQuMTcxQzI5NC45NTkgMzgwLjcyNCAzMDkuMTMgMzg0IDMyNC42NzMgMzg0QzM0MC4yMTYgMzg0IDM1NC45OTcgMzgwLjQ5NSAzNjkuMDE2IDM3My40ODZDMzgzLjAzNSAzNjYuNDc2IDM5NC4zODcgMzU1LjI3NiA0MDMuMDczIDMzOS44ODZDNDA4LjgxMSAzMjkuNzE4IDQxMi41MjEgMzE3LjM4OSA0MTQuMjAyIDMwMi44OTlDNDE1Ljc0NSAyODkuNTk3IDQwNC40OTggMjc4Ljg1NyAzOTEuMTA2IDI3OC44NTdDMzc3LjI0MyAyNzguODU4IDM2Ni45MDQgMjkwLjU2MSAzNjMuMjE4IDMwMy45MjdDMzYxLjQyMSAzMTAuNDQyIDM1OC43MDYgMzE1Ljk1MiAzNTUuMDczIDMyMC40NTdDMzQ3LjQ1NCAzMjkuOTA1IDMzNy4wMTYgMzM0LjYyOSAzMjMuNzU5IDMzNC42MjlDMzE1LjUzIDMzNC42MjkgMzA4LjA2MyAzMzIuNjQ3IDMwMS4zNTkgMzI4LjY4NkMyOTQuODA2IDMyNC41NzEgMjg1LjgxNiAzMTcuNzE0IDI3NC4zODcgMzA4LjExNEMyNTcuNDczIDI5My45NDMgMjQyLjYxNSAyODMuNDI5IDIyOS44MTUgMjc2LjU3MUMyMTcuMTY4IDI2OS41NjIgMjAzLjA3MyAyNjYuMDU3IDE4Ny41MyAyNjYuMDU3Wk0xODcuNTMgMTI4QzE3MS45ODcgMTI4IDE1Ny4yMDYgMTMxLjUwNSAxNDMuMTg3IDEzOC41MTRDMTI5LjMyMSAxNDUuNTI0IDExOC4wNDQgMTU2LjcyNCAxMDkuMzU5IDE3Mi4xMTRDMTAzLjc0MyAxODIuMjQzIDEwMC4wNDEgMTk0LjUxNyA5OC4yNTI5IDIwOC45MzVDOTYuNTk4NSAyMjIuMjc2IDEwNy44MjkgMjMzLjE0MiAxMjEuMjcxIDIzMy4xNDNDMTM1LjA0OSAyMzMuMTQzIDE0NS4zMzYgMjIxLjU2OSAxNDguNjczIDIwOC4yMDJDMTUwLjU2NCAyMDAuNjIzIDE1My42MTIgMTk0LjYxMyAxNTcuODE1IDE5MC4xNzFDMTY1Ljg5MSAxODEuNjM4IDE3Ni4xMDEgMTc3LjM3MSAxODguNDQ0IDE3Ny4zNzFDMTk2LjY3MyAxNzcuMzcxIDIwNC4yMTYgMTc5LjQyOSAyMTEuMDczIDE4My41NDNDMjE3LjkzIDE4Ny41MDUgMjI2Ljg0NCAxOTQuMjg2IDIzNy44MTUgMjAzLjg4NkMyNTQuNTc3IDIxOC42NjcgMjY5LjM1OSAyMjkuNDEgMjgyLjE1OSAyMzYuMTE0QzI5NC45NTkgMjQyLjY2NyAzMDkuMTMgMjQ1Ljk0MyAzMjQuNjczIDI0NS45NDNDMzQwLjIxNiAyNDUuOTQzIDM1NC45OTcgMjQyLjQzOCAzNjkuMDE2IDIzNS40MjlDMzgzLjAzNSAyMjguNDE5IDM5NC4zODcgMjE3LjIxOSA0MDMuMDczIDIwMS44MjlDNDA4LjgxMSAxOTEuNjYxIDQxMi41MjEgMTc5LjMzMiA0MTQuMjAyIDE2NC44NDJDNDE1Ljc0NSAxNTEuNTM5IDQwNC40OTggMTQwLjggMzkxLjEwNiAxNDAuOEMzNzcuMjQzIDE0MC44IDM2Ni45MDQgMTUyLjUwNCAzNjMuMjE4IDE2NS44N0MzNjEuNDIxIDE3Mi4zODUgMzU4LjcwNiAxNzcuODk1IDM1NS4wNzMgMTgyLjRDMzQ3LjQ1NCAxOTEuODQ4IDMzNy4wMTYgMTk2LjU3MSAzMjMuNzU5IDE5Ni41NzFDMzE1LjUzIDE5Ni41NzEgMzA4LjA2MyAxOTQuNTkgMzAxLjM1OSAxOTAuNjI5QzI5NC44MDYgMTg2LjUxNCAyODUuODE2IDE3OS42NTcgMjc0LjM4NyAxNzAuMDU3QzI1Ny40NzMgMTU1Ljg4NiAyNDIuNjE1IDE0NS4zNzEgMjI5LjgxNSAxMzguNTE0QzIxNy4xNjggMTMxLjUwNSAyMDMuMDczIDEyOCAxODcuNTMgMTI4WiIgZmlsbD0id2hpdGUiLz4KPC9zdmc%2BCg%3D%3D"></a>
  <a href="https://weblate.fluxer.tools/projects/flutter-client/"><img alt="Translate on Weblate" src="https://img.shields.io/badge/Translate-4641D9?style=for-the-badge&logo=weblate&logoColor=white"></a>
  <a href="https://docs.fluxer.com"><img alt="Docs" src="https://img.shields.io/badge/Docs-4641D9?style=for-the-badge"></a>
  <a href="https://fluxer.com/roadmap"><img alt="Roadmap" src="https://img.shields.io/badge/Roadmap-4641D9?style=for-the-badge"></a>
  <a href="https://fluxer.com/donate"><img alt="Donate" src="https://img.shields.io/badge/Donate-4641D9?style=for-the-badge"></a>
</p>

<p align="center">
  <a href="https://feedback.fluxer.com"><img alt="Bugs and feature requests go to feedback.fluxer.com. GitHub Issues are closed." src="docs/media/feedback.svg" width="720"></a>
</p>

<p align="center">
  <img alt="Fluxer on a phone: your messages, a community and switching accounts" src="fastlane/metadata/android/en-US/images/phoneScreenshots/1.png" width="300">
</p>

<p align="center"><sub>The server, the web app and the desktop app are in <a href="https://github.com/fluxerapp/fluxer">fluxerapp/fluxer</a>.</sub></p>

## Download

<p>
  <a href="https://apps.apple.com/app/id6761338365"><img alt="Download on the App Store" src="https://img.shields.io/badge/App_Store-4641D9?style=for-the-badge&logo=apple&logoColor=white" height="40"></a>
  <a href="https://play.google.com/store/apps/details?id=com.fluxer"><img alt="Get it on Google Play" src="https://img.shields.io/badge/Google_Play-4641D9?style=for-the-badge&logo=googleplay&logoColor=white" height="40"></a>
  <a href="https://github.com/fluxerapp/flutter_client/releases/latest"><img alt="APK on GitHub" src="https://img.shields.io/badge/APK-4641D9?style=for-the-badge&logo=github&logoColor=white" height="40"></a>
  <a href="https://fluxer.com/download/android"><img alt="Obtainium" src="https://img.shields.io/badge/Obtainium-4641D9?style=for-the-badge&logo=obtainium&logoColor=white" height="40"></a>
</p>

<details>
<summary>APK types and signing certificates</summary>

| APK | For phones | Notifications |
| --- | --- | --- |
| `stablefcm` | with Google Play services | Firebase |
| `stableoss` | without them, such as GrapheneOS | set up [UnifiedPush](https://unifiedpush.org) |

| Build | SHA-256 of the signing certificate |
| --- | --- |
| APKs on GitHub | `91:E4:98:E1:B8:A6:C8:BA:99:41:5E:DB:29:78:29:6B:6C:58:BA:A5:E2:D2:A6:49:CE:C6:2D:A7:A8:29:C7:BC` |
| Google Play | `2D:DE:2A:9D:3D:13:7C:17:87:31:3D:D8:BB:61:F4:59:3C:2A:97:18:05:B3:ED:F6:B8:39:B0:AA:D2:E7:76:C9` |

The Google Play version is signed with Google's key, so one can't update the other.

</details>

<details>
<summary>Fluxer Oxygen desktop canary</summary>

The same code builds [Fluxer Oxygen](https://fluxer.com/help/fluxer-oxygen), our desktop app without Electron. These are early builds with bugs, and we aren't taking bug reports for them yet.

| Platform | Get it |
| --- | --- |
| Windows x64 | [Installer](https://pkgs.fluxer.com/oxygen/latest/windows) or [portable](https://pkgs.fluxer.com/oxygen/latest/windows-portable) |
| macOS on Apple silicon | [Installer](https://pkgs.fluxer.com/oxygen/latest/macos) or [portable](https://pkgs.fluxer.com/oxygen/latest/macos-portable) |
| Linux x64 | [AppImage](https://pkgs.fluxer.com/oxygen/latest/linux-appimage) or [Flatpak](https://pkgs.fluxer.com/oxygen/latest/linux-flatpakref) |

</details>

## Development

You need Flutter 3.50.2 on the stable channel and [rustup](https://rustup.rs). This runs the canary app on Android:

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

## Contributing

- Read the [contributing guide](CONTRIBUTING.md) and [code of conduct](https://docs.fluxer.com/code-of-conduct/)
- Small bug fixes are welcome without asking first
- For bigger changes or features, check with us first in [Fluxer Labs](https://fluxer.gg/fluxer-labs) or on [Fluxer Feedback](https://feedback.fluxer.com)
- Sign off and sign every commit ([DCO](DCO))

## Security and licence

- Report security problems privately at [fluxer.com/security](https://fluxer.com/security)
- Code is [AGPL-3.0](LICENSE) with an [app store exception](LICENSE-APPSTORE-EXCEPTION)
- [Name and marks policy](https://fluxer.com/governance#name-and-marks)
