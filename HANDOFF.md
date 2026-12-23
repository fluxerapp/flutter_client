# HANDOFF — Fluxer Oxygen Local (Chamadas, Áudio, Anti-ruído DeepFilterNet 3 e Compartilhamento de Tela)

Data: 2026-12-22  
Branch: `codex/oxygen-desktop`  
Repositório: `/home/quini/Documentos/ChatGPT/Fluxer Oxygen`

## 1. O que foi concluído

### Anti-ruído neural nível Krisp: **DeepFilterNet 3** integrado nativamente
- Discord usa **Krisp** (proprietário/fechado). Para atingir qualidade equivalente contra **digitação de teclado mecânico, cliques de mouse e ruído de fundo** em código aberto (MIT/Apache-2.0), o **DeepFilterNet 3** (`Rikorose/DeepFilterNet`, modelo ONNX 48 kHz / 480 amostras embarcado no binário) foi integrado diretamente no plugin nativo `libfluxer_voice_plugin.so`:
  - **Wrapper Rust panic-safe (`packages/fluxer_voice/native/deepfilter/`):** compila `libfnf_deepfilter.a` dentro de container Ubuntu 22.04 (`GLIBC_2.35`, compatível com `org.gnome.Platform/x86_64/50` / `GLIBC_2.42`), com `tract` fixado em `=0.21.4`, `atten_lim = 100 dB`, `post_filter_beta = 0.02`, `min_db_thresh = -10 dB`, `ReduceMask::MAX`, modelo embarcado (`default-model`) e reset instantâneo via clone de template limpo.
  - **Engine C++ (`packages/fluxer_voice/native/src/deepfilter_engine.{h,cc}`):** normaliza `[-32768, 32767]` ↔ `[-1, 1]`, processa 48 kHz diretamente e reamostra 16/32 kHz com `speexdsp`, com `kDeepFilterWarmupFrames = 4` (40 ms) para troca ao vivo sem cliques e recuperação automática de NaN/Inf.
  - **Build e ABI (`tool/linux_flatpak/build_local_voice_plugin.sh`):** linka `libfluxer_voice_plugin.so` com `-Wl,--exclude-libs,ALL`, `-Wl,-z,noexecstack` (necessário para `dlopen` no `glibc 2.42`, já que o assembly AVX2 do `tract-linalg` marcava `GNU_STACK` como `RWE`) e `-fno-devirtualize` em `webrtc_noise_filter.cc` (evita devirtualização especulativa de `FlutterWebRTCBase::audio_processing()` que referenciava símbolo interno oculto `EnsureWebRTCInitialized`).
  - **Integração no Flutter e UI:**
    - Novo backend `NoiseSuppressionBackend.deepFilter` (`NativeNoiseFilterBackend.deepFilter` = 3) definido como padrão em **Voz focada** (`kDefaultNoiseSuppressionBackend`), com fallback em cascata `DeepFilterNet 3 → RNNoise → WebRTC`.
    - Selecionável ao vivo (sem derrubar a call) em Configurações → Voz e Vídeo e no menu da call (`Nenhum`, `WebRTC`, `Noise gate`, `RNNoise`, `DeepFilterNet 3`), com descrições em `pt_BR` e `en`.
  - **Benchmark nativo (`noise_filter_test` no AMD Ryzen 5 5600):**
    - Cliques de teclado mecânico (48 kHz): RNNoise `-28,0 dB` vs **DeepFilterNet 3 `-170,0 dB`** (silenciado a zero digital).
    - Preservação de voz (48/32/16 kHz): **`-0,2 dB`** (voz preservada).
    - Ruído branco: `-38,0 dB` (48 kHz) / `-175,6 dB` (32 e 16 kHz).
    - Latência por frame de `10 ms`: média **`0,53 ms`** (`529 µs`), máx. `1,71 ms` — < 1% de CPU total.

### Entrada em call sem travamento (Flatpak sandbox + fallback nativo em Dart)
- **Override só de leitura (`~/.local/share/flatpak/overrides/com.fluxer.oxygen.custom`):** idêntico ao de `com.fluxer.oxygen.canary`, reutilizando o serviço `fluxer-oxygen-network.service` sem alterá-lo (`xdg-run/fluxer-oxygen-network:ro` + `DBUS_SYSTEM_BUS_ADDRESS=unix:path=/run/user/1000/fluxer-oxygen-network/bus`). Validado no sandbox: leitura de `NetworkManager` funciona, escrita (`Enable`) e sockets reais de sistema continuam bloqueados.
- **Fallback em Dart (`lib/core/desktop/linux/safe_connectivity_platform.dart` + `lib/main.dart`):** envolve `ConnectivityPlatform.instance` em pacotes Linux sandboxed (Flatpak/Snap) com timeout de `2 s` e absorção de erros do stream. Se o proxy D-Bus estiver ativo, responde normalmente em ~7 ms; se estiver desligado, faz fallback para online (`ConnectivityResult.other`) em vez de travar o LiveKit por 35 s.

### Correções anteriores de voz, medidor e compartilhamento de tela (Wayland/KDE)
- **Medidor de microfone em chamadas diretas (P2P/mesh):** `lib/features/voice/presentation/widgets/settings_menus/input_level_meter.dart` observa `room` e `mesh.local`, corrigindo o medidor zerado em chamadas diretas e corridas de troca de track.
- **Áudio do sistema em P2P:** `lib/features/voice/services/mesh/mesh_transport.dart` usa `createScreenShareTrack` quando `captureScreenAudio` é `false` (evita loopback forçado pelo helper do LiveKit).
- **Fluxo pré-portal no Wayland/KDE:** diálogo `lib/features/voice/presentation/widgets/screen_share_picker/portal_setup.dart` antes do seletor do KDE, com áudio do sistema sempre iniciando desligado, seleção de modo/resolução/FPS e teardown/reconciliação corrigidos (`setSelfStream`, `local_audio.dart`, `region_hot_swap.dart`, `teardown.dart`).

### Build, instalação, testes e comparação de RAM
- **Testes automatizados:**
  - Nativos C++/Rust (`noise_filter_test`): **100% passaram (`OK`)**, incluindo testes e benchmarks do DeepFilterNet 3.
  - Flutter (`tool/linux_flatpak/test_local.sh`): **161/161 testes executados passaram** (109 da rodada anterior + 52 desta rodada: `safe_connectivity_platform_test`, `noise_filter_provider_test`, `processing_profile_test`, `voice_settings_state_test`, `settings_applicator_test`, `local_settings_providers_test`).
- **Pacote Flatpak local instalado (`--user`):**
  - ID: `com.fluxer.oxygen.custom` / Nome: `Fluxer Oxygen Local`
  - Bundle: `build/local/Oxygen-Local.flatpak` (`95 MB` comprimido / `345,1 MB` instalado)
  - Commit instalado: `fbc8bedc9598a20cf2f13f9bdddfe6de67db75230361484b6b540561bdbff728`
  - `dlopen` de `/app/oxygen/lib/libfluxer_voice_plugin.so` validado dentro do sandbox real (`GNOME Platform 50` / `glibc 2.42`).
  - `com.fluxer.oxygen.custom` iniciado com sucesso no Wayland/KDE, proprietário de `com.fluxer.oxygen.custom` no D-Bus (`true`).
- **Comparação de RAM medida na máquina (PSS = RAM real sem duplicar memória compartilhada):**
  - **Fluxer original (`app.fluxer.Fluxer`, Electron, 15 processos):** `664,5 MiB` PSS (`1147,5 MiB` RSS somado, `0 MiB` swap).
  - **Fluxer Oxygen Local (`com.fluxer.oxygen.custom`, Flutter, 6 processos):**
    - Recém-aberto (com DeepFilterNet 3 embutido): **`70,2 MiB` PSS** (`87,6 MiB` RSS, `0 MiB` swap).
    - Em segundo plano / ocioso: **`272,7 MiB`** totais (`131,5 MiB` PSS + `141,2 MiB` SwapPss).
    - Em call ativa (pico sem swap): **`452,1 MiB` PSS** (`502,8 MiB` RSS, `0 MiB` swap).
- **Isolamento preservado:**
  - `com.fluxer.oxygen.canary` intacto (commit `75cdc8af7b7fc462fdf036bea2171cadfac58ebc4ebbbb480fd10c74356bc06c`).
  - Handler `fluxer://` preservado em `com.fluxer.oxygen.canary.desktop`.
  - `fluxer-oxygen-network.service` não modificado (segue `active`).
  - `app.fluxer.Fluxer` não foi alterado nem encerrado.

## 2. Como abrir, reconstruir e testar a versão local

- **Abrir:** menu do KDE → **Fluxer Oxygen Local**, ou `flatpak run com.fluxer.oxygen.custom`.
- **Encerrar apenas o local:** `flatpak kill com.fluxer.oxygen.custom`.
- **Perfil isolado:** `~/.var/app/com.fluxer.oxygen.custom/`.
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

## 3. Próximas etapas

### Validação manual em chamada real
1. No **Fluxer Oxygen Local** já aberto, entrar em call e verificar em **Configurações → Voz e Vídeo** (ou menu da call) se **Voz focada** (ou Personalizado → **DeepFilterNet 3**) está ativo.
2. Digitar no teclado mecânico com amigos na call (com e sem falar ao mesmo tempo) e validar que o som das teclas desapareceu sem cortar sua voz. Se achar muito agressivo ou suave em sussurros, podemos ajustar `min_db_thresh` (atual `-10 dB`) e `post_filter_beta` (atual `0.02`) em `packages/fluxer_voice/native/deepfilter/src/lib.rs` (ou expor um seletor de intensidade Normal/Agressivo na UI).
3. Validar também o medidor de microfone em chamada direta P2P e o compartilhamento de tela no Wayland/KDE (modal pré-portal com áudio do sistema desligado por padrão).

### Próximas melhorias técnicas e de paridade 1:1
- **Áudio por aplicativo / sem eco no compartilhamento de tela no Linux:** excluir áudio da própria chamada do loopback do PipeWire.
- **Organização Git:** todas as alterações continuam no working tree de `codex/oxygen-desktop` sem commit automático; revisar e commitar após validar a call real.
- **Pigeon em outras plataformas:** `packages/fluxer_voice/pigeons/noise_filter.dart` foi atualizado junto com Dart e Linux (`noise_filter.g.dart` / `linux/noise_filter.g.h`); se for compilar para Windows/Android/iOS/macOS no futuro, rodar `dart run pigeon` para sincronizar os outros alvos.
- **Demais frentes de paridade 1:1:** interface, atalhos globais, notificações, bandeja e eventuais preferências extras.
