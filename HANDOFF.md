# HANDOFF — Fluxer Oxygen Local (Voz, Áudio, Anti-ruído, Bandeja KDE, Atalhos Wayland e PiP)

Data: 2026-12-24  
Branch: `codex/oxygen-desktop`  
Repositório: `/home/quini/Documentos/ChatGPT/Fluxer Oxygen`

## 1. O que foi concluído

### Anti-ruído neural DeepFilterNet 3 + presets ao vivo (`Suave`, `Equilibrado`, `Máximo`)
- **DeepFilterNet 3** (`Rikorose/DeepFilterNet`, modelo ONNX 48 kHz embarcado, MIT/Apache-2.0) integrado nativamente em `libfluxer_voice_plugin.so` como padrão em **Voz focada**, com fallback em cascata `DeepFilterNet 3 → RNNoise → WebRTC`:
  - **Wrapper Rust (`packages/fluxer_voice/native/deepfilter/`):** `fnf_df_create_with_level` com 3 níveis selecionáveis ao vivo (lazy-loaded sem gastar RAM extra se não usados):
    - **Suave** (`light`): `atten_lim = 25 dB`, `min_db_thresh = -18 dB`, `post_filter = 0.0` (voz/sussurros mais naturais; teclado `-25,0 dB`).
    - **Equilibrado** (`balanced`): `atten_lim = 45 dB`, `min_db_thresh = -14 dB`, `post_filter = 0.01` (teclado `-45,0 dB`).
    - **Máximo** (`maximum`, padrão): `atten_lim = 100 dB`, `min_db_thresh = -10 dB`, `post_filter = 0.02` (teclado mecânico silenciado em `-170,0 dB`, voz preservada em `-0,2 dB`, latência média `~0,72 ms/frame`).
  - **UI:** seletor de intensidade em **Configurações → Voz e Vídeo** (em *Voz focada* e *Personalizado*) e no menu `...` da chamada (`hud_more_options_menu.dart`).

### Ícone da bandeja no KDE/Flatpak sempre visível (`org.kde.StatusNotifierItem`)
- **Causa raiz:** o `libnativeapi` tentava reivindicar o nome de barramento `org.kde.StatusNotifierItem-<pid>-<n>` (PID `2` dentro do sandbox Flatpak), que o `xdg-dbus-proxy` rejeita e colide entre Flatpaks — disparando `OnNameLost` e impedindo o registro no `StatusNotifierWatcher`. O único ícone que o usuário via ao fechar a janela era o indicador genérico de app em segundo plano do KDE.
- **Solução (`lib/core/desktop/tray/linux_status_notifier_icon.dart` + `tray.dart` + `tray_icon.dart` + `tray_state.dart`):** implementação nativa em Dart via `package:dbus` sobre conexão D-Bus dedicada, exportando `/StatusNotifierItem` (`IconPixmap` ARGB32, `Status: Active`, clique esquerdo alterna janela) e `/StatusNotifierItem/Menu` (`com.canonical.dbusmenu` completo: Mostrar/Ocultar, Configurações, Status, Contas, Mutar, Ensurdecer, Desconectar, Reiniciar e Sair) e registrando pelo nome único (`:1.xxx/StatusNotifierItem`) desde a abertura do app, com re-registro automático se o painel do Plasma reiniciar. Inclui **badge visual de status** no ícone (verde em call, âmbar mutado, vermelho ensurdecido/menções não lidas), tooltip dinâmico de call/menções e detecção automática de tema claro/escuro do KDE via `org.freedesktop.portal.Settings` (`color-scheme`).

### Auréola de fala instantânea, volume dos amigos e correção do mini player (PiP)
- **Delay na auréola de fala (`lib/features/voice/providers/active_speakers_provider.dart`):** em salas LiveKit (servidores), a auréola esperava o evento `ActiveSpeakersChangedEvent` vindo do servidor (~500–800 ms). Agora o participante local é dirigido diretamente pelo `AudioVisualizer` local do microfone (`smoothTransition: false`, emissão imediata sem debounce de entrada, release de `220 ms` e limpeza imediata quando mutado/desabilitado), mantendo fallback automático para eventos do servidor se o visualizador falhar.
- **Volume individual dos participantes (`room_events.dart`, `remote_audio.dart`, `participant_volume_utils.dart`, `participant_track_resolver.dart`, `participant_menu.dart`, `stream_items.dart`, `participant_volume_provider.dart`):**
  - **Causa raiz:** em chamadas LiveKit, `RoomEvents` nunca escutava `TrackSubscribedEvent` (nem `TrackUnmutedEvent`); `publication.subscribe()` só envia sinalização e retorna com `publication.track == null`, então o volume salvo (ex.: `200%`) nunca era aplicado quando a faixa de áudio chegava ao entrar, reconectar ou receber outro participante. Além disso, o slider usava `commitOnEnd: true` (sem retorno ao vivo ao arrastar), `parseUserIdFromParticipantIdentity` ignorava identidades numéricas puras ou por `connectionId`/`sessionId`, e erros de `Helper.setVolume` eram silenciosos.
  - **Solução:** aplicação automática ao receber `TrackSubscribedEvent` e `TrackUnmutedEvent` em faixas remotas de voz, atualização ao vivo enquanto arrasta o slider (tanto de participante quanto de stream), resolução de `userId` com fallback via `voiceStatesMapProvider` (incluindo `connectionId`/`sessionId`) e proteção contra dispose/erro isolado por faixa.
- **Mini player colado/cortado na borda (`lib/features/voice/presentation/widgets/pip/pip_layer.dart`):** `VoicePipLayer` usava `MediaQuery.sizeOf(context)` (altura total da janela) mesmo estando dentro de `Padding(top: kNativeTitlebarHeight)` (`32 px`) em `lib/app.dart`, cortando `12 px` da borda inferior do PiP. Agora mede o tamanho real da área útil com `LayoutBuilder`, mantendo margem simétrica de `20 px` em todas as bordas com os 4 cantos arredondados visíveis.

### Compartilhamento de tela no Linux/PipeWire sem eco da call (e por aplicativo)
- **Roteador PipeWire/PulseAudio (`lib/features/voice/services/linux_screen_audio_router.dart`):**
  - Cria um sink virtual `fluxer_screen_audio_<pid>` (`priority.session=0`, sem alterar a saída padrão do usuário nem o EasyEffects).
  - Liga via `pw-link` as portas de saída dos aplicativos de reprodução (`Stream/Output/Audio`), **excluindo automaticamente** os streams do próprio Fluxer Oxygen (`WEBRTC VoiceEngine` / `fluxer_oxygen` / `FLATPAK_ID`) para eliminar eco da chamada.
  - Redireciona automaticamente o stream `"System audio loopback"` do `flutter_webrtc` via `pactl move-source-output` (com `LC_ALL=C` para independência de idioma) e acompanha novos apps em tempo real via `pactl subscribe`, descarregando o módulo ao encerrar o compartilhamento ou sair da call.
- **Seletor no modal pré-portal (`portal_setup.dart`) e troca ao vivo durante a live (`stream_settings_menu.dart`):** ao ativar *Compartilhar áudio*, permite escolher **Todo o sistema (sem eco)** (padrão) ou **um aplicativo específico** atualmente reproduzindo áudio — e, durante a transmissão no Linux/PipeWire, o submenu **Fonte de áudio** no menu de configurações da live permite alternar entre apps ou **Mudo (sem áudio)** ao vivo sem encerrar a transmissão.
- **Correção da janela duplicada do seletor de tela no Wayland/KDE (`tool/linux_flatpak/build_local_webrtc_plugin.sh`, `tool/linux_flatpak/build_local.sh`):**
  - **Causa raiz:** na primeira chamada de `getDisplayMedia` com `source_id == "0"`, o `flutter_screen_capture.cc` chamava `BuildDesktopSourcesList(["screen"], true)`, instanciando `RTCDesktopMediaListImpl` na `libwebrtc.so` — cujo construtor já chamava `capturer_->Start()` e abria a 1ª janela do portal XDG ScreenCast enquanto `CreateDesktopCapturer` + `Start()` abria a 2ª janela lado a lado.
  - **Solução:** recompilação local isolada de `libflutter_webrtc_plugin.so` (em cópia temporária, sem tocar em `~/.pub-cache`, mantendo `HAVE_LIBPULSE` ativo) com um `WaylandPortalScreenSource` sintético (vtable e offset `+8` verificados 1:1 contra `MediaSourceImpl` via `static_assert`) quando `XDG_SESSION_TYPE=wayland` e `source_id == "0"`, pulando `BuildDesktopSourcesList` para abrir sempre apenas uma janela do portal.

### Atalhos globais e Push-to-Talk no Wayland/KDE (`org.freedesktop.portal.GlobalShortcuts`)
- **Cliente XDG Portal (`lib/features/input/services/linux_global_shortcuts.dart` + `global_shortcuts_provider.dart`):** integra `org.freedesktop.portal.GlobalShortcuts` (v1/v2) no Linux/Wayland, convertendo atalhos para a sintaxe XKB (`CTRL+SHIFT+m`, `F13`, `grave`, etc.), escutando `Activated` (press) e `Deactivated` (release — suportando Push-to-Talk e Push-to-Mute mesmo em jogos/outras janelas), habilitando a opção **Atalho global** em `row_menus.dart` e expondo o botão **Configurar atalhos globais (Wayland)** em Configurações → Atalhos (`ConfigureShortcuts` v2 do KDE).

### Otimização de RAM no Linux (`519,9 MiB` → `344,8 MiB` PSS aberto / `-48%` vs Fluxer Electron)
- **Carregamento sob demanda do WPE WebKit (`linux/runner/my_application.cc`, `lib/core/desktop/linux_runtime.dart`, `tool/linux_flatpak/build_local_runner.sh`, `sign_in_webview_dialog.dart`, `youtube_webview.dart`):** remove o link antecipado de `libflutter_inappwebview_linux_plugin.so` no runner local e carrega via `dlopen` apenas quando um WebView (SSO ou embed YouTube) realmente abre, eliminando `~58,6 MiB` PSS de `libWPEWebKit` + `WPENetworkProcess` ocioso no boot.
- **Teto de `ImageCache` e Skia GPU Cache no Linux (`lib/core/bootstrap/image_cache_config.dart`, `lib/core/providers/app/memory_trim.dart`):** reduz o orçamento desktop de `100 MiB` / `4000` entradas para `48 MiB` / `2500` entradas, ativa `Skia.setResourceCacheMaxBytes` em `48 MiB` no Linux (antes só rodava no Android) e limpa superfícies Skia + `malloc_trim(0)` ao ocultar para a bandeja.
- **Liberação do DeepFilterNet 3 fora de call e na troca de preset (`packages/fluxer_voice/native/src/noise_filter.cc`, `deepfilter_engine.h`, `noise_filter_provider.dart`, `teardown.dart`, `voice_mic_test_section.dart`):** destrói modelos ONNX inativos ao sair da chamada, encerrar teste de mic ou trocar de preset (após o crossfade de 60 ms) e devolve páginas ao SO via `malloc_trim(0)`.
- **Limitação de arenas `glibc` (`tool/linux_flatpak/build_local.sh`):** define `MALLOC_ARENA_MAX=2` no metadata do Flatpak local (caiu de `74` arenas de `64 MiB` para `0`).

### Integração Flatpak/KDE (`autostart.dart`, `desktop_file_actions.dart`)
- **Iniciar com o sistema + Iniciar minimizado na bandeja no Flatpak (`org.freedesktop.portal.Background`):** habilita as opções em Configurações → Desktop dentro do Flatpak, registrando o comando `fluxer_oxygen --autostart` via portal XDG Background.
- **"Mostrar na pasta" nos downloads (`org.freedesktop.portal.OpenURI.OpenDirectory`):** usa o portal XDG enviando o descritor do arquivo (`DBusUnixFd`) para abrir o Dolphin já destacando o arquivo baixado (com fallback para `org.freedesktop.FileManager1` e pasta pai).

### Base já consolidada (commits anteriores)
- Entrada em call no Flatpak corrigida (override só de leitura `com.fluxer.oxygen.custom` reutilizando `fluxer-oxygen-network.service` + fallback de conectividade em Dart `safe_connectivity_platform.dart`).
- Medidor de microfone P2P e correção de áudio indesejado em compartilhamento P2P (`mesh_transport.dart`).
- Identidade, perfil (`~/.var/app/com.fluxer.oxygen.custom/`) e atalho independentes (`Fluxer Oxygen Local`), preservando `com.fluxer.oxygen.canary`, `fluxer://`, `fluxer-oxygen-network.service` e `app.fluxer.Fluxer`.

## 2. Como abrir, reconstruir e testar a versão local

- **Abrir:** menu do KDE → **Fluxer Oxygen Local**, ou `flatpak run com.fluxer.oxygen.custom`.
- **Encerrar apenas o local:** clique direito no ícone da bandeja → **Sair**, ou `flatpak kill com.fluxer.oxygen.custom`.
- **Recompilar apenas Dart/UI + empacotar + instalar:**
  ```bash
  cd "/home/quini/Documentos/ChatGPT/Fluxer Oxygen"
  bash tool/linux_flatpak/build_local.sh
  flatpak install --user --reinstall -y build/local/Oxygen-Local.flatpak
  ```
- **Recompilar também o plugin de voz/DeepFilterNet 3 (após mudanças em C++/Rust):**
  ```bash
  cd "/home/quini/Documentos/ChatGPT/Fluxer Oxygen"
  bash tool/linux_flatpak/build_local_voice_plugin.sh
  bash tool/linux_flatpak/build_local.sh
  flatpak install --user --reinstall -y build/local/Oxygen-Local.flatpak
  ```
- **Rodar testes Flutter:**
  ```bash
  cd "/home/quini/Documentos/ChatGPT/Fluxer Oxygen"
  bash tool/linux_flatpak/test_local.sh -r expanded test/caminho/do_teste.dart
  ```

## 3. Validação e notas
- **Testes nativos (`noise_filter_test`):** 100% passaram (`OK`), incluindo todos os 3 níveis do DeepFilterNet 3.
- **Testes Flutter (`test_local.sh`):** 60/60 nos testes diretos das alterações (e 100/100 na suíte ampliada de voz/desktop: bandeja SNI, conectividade, atalhos globais Wayland, auréola local de fala, volume individual com `TrackSubscribedEvent`/`TrackUnmutedEvent`, mini player PiP, roteador PipeWire sem eco, modal pré-portal, DeepFilterNet 3 e medidor P2P).
- **Notas para próximas etapas:**
  - `pubspec.yaml` e `pubspec.lock` mantêm o perfil OSS local (sem `fluxer_billing`) fora dos commits.
  - Em `packages/fluxer_voice/pigeons/noise_filter.dart`, apenas Dart e Linux foram atualizados; se compilar para Android/iOS/Windows no futuro, rode `dart run pigeon`.
