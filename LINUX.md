# Fluxer Oxygen — Linux Desktop Improvements

This fork builds on Fluxer Oxygen (the Flutter desktop client) with native Linux, Wayland, KDE Plasma, PipeWire, and Flatpak improvements packaged as an independent user Flatpak (`com.fluxer.oxygen.custom`).

## What's Included

### Voice & Noise Suppression
- **Native DeepFilterNet 3 neural noise suppression** (`packages/fluxer_voice/native/deepfilter/`): embedded 48 kHz ONNX model compiled into `libfluxer_voice_plugin.so`, set as the default in **Voice Focus** with automatic fallback (`DeepFilterNet 3 → RNNoise → WebRTC`).
  - Live selectable strength presets (**Light**, **Balanced**, **Maximum**) in **Settings → Voice & Video** and the in-call `...` menu.
  - Inactive ONNX models are released when leaving voice calls, stopping mic tests, or switching presets (`malloc_trim(0)`).
- **Instant local speaking indicator** (`lib/features/voice/providers/active_speakers_provider.dart`): drives the local speaking ring directly from the local microphone `AudioVisualizer` in LiveKit rooms instead of waiting for server round-trip events.
- **Participant volume sync** (`room_events.dart`, `remote_audio.dart`, `participant_volume_utils.dart`): applies saved per-participant volumes automatically on `TrackSubscribedEvent` / `TrackUnmutedEvent`, updates live while dragging volume sliders, and resolves participant identities reliably.
- **PiP layout fix** (`lib/features/voice/presentation/widgets/pip/pip_layer.dart`): measures actual content bounds with `LayoutBuilder` below the native titlebar so the floating mini-player keeps symmetric margins.
- **P2P voice fixes**: live P2P mic input meter and fix for unintended audio capture when screen-share audio is unchecked.

### Wayland & PipeWire Screen Sharing
- **Echo-free & per-app screen-share audio routing** (`lib/features/voice/services/linux_screen_audio_router.dart`):
  - Creates a temporary virtual PipeWire/PulseAudio null sink (`priority.session=0`, leaving the default system output untouched).
  - Routes playback streams via `pw-link` while automatically excluding Fluxer Oxygen's own call audio to eliminate echo.
  - Supports selecting **All apps (no echo)** or a **specific playback app** before sharing (`portal_setup.dart`), and **switching apps or muting stream audio live** during an active share (`stream_settings_menu.dart`) without restarting capture.
- **Single XDG ScreenCast portal dialog on Wayland** (`tool/linux_flatpak/build_local_webrtc_plugin.sh`): patches a staged build of `flutter_webrtc` (`flutter_screen_capture.cc`) so the first `getDisplayMedia()` call does not instantiate `RTCDesktopMediaListImpl` (which previously opened a second duplicate KDE ScreenCast portal window side by side), while keeping PulseAudio loopback (`HAVE_LIBPULSE`) enabled.

### KDE Plasma, Wayland & Flatpak Integration
- **Always-visible StatusNotifierItem tray icon** (`lib/core/desktop/tray/linux_status_notifier_icon.dart`, `tray_icon.dart`, `tray_state.dart`):
  - Pure-Dart D-Bus SNI + `com.canonical.dbusmenu` implementation registered under the connection's unique name (working cleanly inside Flatpak sandboxes and re-registering automatically after panel restarts).
  - Status badge on the tray icon (green in call, amber muted, red deafened or unread mentions), dynamic call/mention tooltip, and automatic light/dark monochrome tone via `org.freedesktop.portal.Settings` (`color-scheme`).
- **Wayland global shortcuts & Push-to-Talk** (`lib/features/input/services/linux_global_shortcuts.dart`): integrates `org.freedesktop.portal.GlobalShortcuts` (v1/v2) for press/release global hotkeys and KDE's `ConfigureShortcuts` dialog.
- **Flatpak autostart & start minimized** (`lib/core/desktop/autostart/autostart.dart`): integrates `org.freedesktop.portal.Background` (`RequestBackground` with `fluxer_oxygen --autostart`).
- **Flatpak file reveal** (`lib/core/desktop/downloads/desktop_file_actions.dart`): uses `org.freedesktop.portal.OpenURI.OpenDirectory` (`DBusUnixFd`) so "Show in Folder" opens the file manager with the downloaded file highlighted, falling back to `org.freedesktop.FileManager1`.
- **Flatpak connectivity fallback** (`lib/core/desktop/linux/safe_connectivity_platform.dart`): prevents voice calls from stalling when NetworkManager D-Bus access is restricted inside the sandbox.

### Linux Memory Optimization
- **Lazy-loaded WPE WebKit** (`linux/runner/my_application.cc`, `lib/core/desktop/linux_runtime.dart`): loads `libflutter_inappwebview_linux_plugin.so` via `dlopen` only when an in-app WebView (SSO or YouTube embed) is actually opened.
- **Bounded caches & allocator tuning**: 48 MiB Linux caps for Flutter `ImageCache` and Skia GPU resource cache, cache trim + `malloc_trim(0)` when hiding to tray, and `MALLOC_ARENA_MAX=2` in the Flatpak metadata.

## Prerequisites

- **OS:** Linux x86_64 (tested on Wayland / KDE Plasma with PipeWire)
- **Base Flatpak runtime/assets:** `com.fluxer.oxygen.canary` installed for the current user (`flatpak install --user ...`) matching the commit pinned in `tool/linux_flatpak/build_local.sh`
- **Flutter SDK:** matching the Canary release engine (`FLUTTER_ROOT`, defaults to `~/.cache/oxygen-dev/flutter`)
- **Container runtime:** `podman` (used to build glibc 2.35-compatible native `.so` binaries against `ubuntu:22.04`)
- **Packaging & audio tools:** `flatpak`, `desktop-file-utils`, and `pipewire` / `pulseaudio-utils` (`pw-dump`, `pw-link`, `pactl`)

## Build & Install (Independent Local Flatpak)

The build scripts package an independent Flatpak (`com.fluxer.oxygen.custom`, launcher **Fluxer Oxygen Local**) with its own profile (`~/.var/app/com.fluxer.oxygen.custom/`), without modifying an existing `com.fluxer.oxygen.canary` installation or `fluxer://` handler.

1. Configure the OSS build profile and fetch Dart packages:
   ```bash
   dart tool/configure_build.dart --profile=oss
   flutter pub get
   ```
2. Build and package the Flatpak (automatically compiles the GTK runner, `libfluxer_voice_plugin.so` with DeepFilterNet 3, and patched `libflutter_webrtc_plugin.so` when needed):
   ```bash
   bash tool/linux_flatpak/build_local.sh
   ```
3. Install for the current user:
   ```bash
   flatpak install --user --reinstall -y build/local/Oxygen-Local.flatpak
   ```
4. Launch from your application menu (**Fluxer Oxygen Local**) or terminal:
   ```bash
   flatpak run com.fluxer.oxygen.custom
   ```

### Rebuilding Individual Native Components

```bash
# GTK runner + libsecret plugin
bash tool/linux_flatpak/build_local_runner.sh

# Voice plugin + DeepFilterNet 3 (Rust/C++)
bash tool/linux_flatpak/build_local_voice_plugin.sh

# Patched flutter_webrtc plugin (Wayland single-portal fix + libpulse loopback)
bash tool/linux_flatpak/build_local_webrtc_plugin.sh
```

## Running Tests

```bash
bash tool/linux_flatpak/test_local.sh -r expanded \
  test/core/desktop/tray \
  test/core/desktop/autostart/autostart_test.dart \
  test/core/desktop/downloads/desktop_file_actions_test.dart \
  test/features/input/services/linux_global_shortcuts_test.dart \
  test/features/voice/services/linux_screen_audio_router_test.dart \
  test/features/voice/providers/active_speakers_provider_test.dart \
  test/features/voice/services/session/room_events_volume_test.dart
```

## Notes

- If you build for Android/iOS/Windows after changing `packages/fluxer_voice/pigeons/noise_filter.dart`, regenerate platform bindings with `dart run pigeon`.
- `tool/linux_flatpak/build_local.sh` pins the base `com.fluxer.oxygen.canary` commit to guarantee binary compatibility with the bundled `libflutter_linux_gtk.so` and `libwebrtc.so`. Verify ABI compatibility before bumping that commit hash.
