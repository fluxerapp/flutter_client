import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/open_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class SoundboardCallScope extends ConsumerStatefulWidget {
  const SoundboardCallScope({
    required this.close,
    required this.child,
    super.key,
  });

  final VoidCallback close;
  final Widget child;

  @override
  ConsumerState<SoundboardCallScope> createState() =>
      _SoundboardCallScopeState();
}

class _SoundboardCallScopeState extends ConsumerState<SoundboardCallScope> {
  late final OpenSoundboard _open;

  @override
  void initState() {
    super.initState();
    _open = ref.read(openSoundboardProvider.notifier);
    ref.listenManual(soundboardCallProvider, (_, String? channelId) {
      if (channelId == null) {
        _close();
      }
    });
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _open.opened(_close);
      }
    });
  }

  @override
  void dispose() {
    final VoidCallback close = _close;
    final OpenSoundboard open = _open;
    SchedulerBinding.instance.addPostFrameCallback((_) => open.closed(close));
    super.dispose();
  }

  void _close() {
    if (mounted) {
      widget.close();
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
