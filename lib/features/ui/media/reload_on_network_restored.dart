import 'package:fluxer_app/core/media/network_restored.dart';
import 'package:fluxer_app/material_ui.dart';

class ReloadOnNetworkRestored extends StatefulWidget {
  const ReloadOnNetworkRestored({required this.builder, super.key});

  final Widget Function(BuildContext context, VoidCallback onFailed) builder;

  @override
  State<ReloadOnNetworkRestored> createState() =>
      _ReloadOnNetworkRestoredState();
}

class _ReloadOnNetworkRestoredState extends State<ReloadOnNetworkRestored> {
  int _attempt = 0;
  bool _waiting = false;

  @override
  void dispose() {
    _stopWaiting();
    super.dispose();
  }

  void _waitForNetwork() {
    if (_waiting) {
      return;
    }
    _waiting = true;
    NetworkRestored.instance.addListener(_reload);
  }

  void _stopWaiting() {
    if (!_waiting) {
      return;
    }
    _waiting = false;
    NetworkRestored.instance.removeListener(_reload);
  }

  void _reload() {
    _stopWaiting();
    setState(() => _attempt++);
  }

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(
      key: ValueKey<int>(_attempt),
      child: widget.builder(context, _waitForNetwork),
    );
  }
}
