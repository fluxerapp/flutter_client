import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';

class AccountSessionsHost extends StatefulWidget {
  const AccountSessionsHost({
    required this.controller,
    required this.child,
    super.key,
  });

  final AccountSessionsController controller;
  final Widget child;

  @override
  State<AccountSessionsHost> createState() => _AccountSessionsHostState();
}

class _AccountSessionsHostState extends State<AccountSessionsHost>
    with WidgetsBindingObserver {
  static const Duration _kLeavingGrace = Duration(seconds: 5);

  AppLifecycleState _lifecycle = AppLifecycleState.resumed;
  DateTime _lifecycleSince = clock.now();
  late AccountSession _active = widget.controller.active;
  late List<AccountSession> _loaded = widget.controller.loaded;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    final AccountSession active = widget.controller.active;
    final List<AccountSession> loaded = widget.controller.loaded;
    if (!mounted ||
        (identical(active, _active) && listEquals(loaded, _loaded))) {
      return;
    }
    setState(() {
      _active = active;
      _loaded = loaded;
    });
  }

  bool get _isLeavingApp => switch (_lifecycle) {
    AppLifecycleState.resumed => false,
    AppLifecycleState.paused =>
      clock.now().difference(_lifecycleSince) < _kLeavingGrace,
    _ => true,
  };

  @override
  void didHaveMemoryPressure() {
    if (!_isLeavingApp) {
      widget.controller.handleMemoryPressure();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lifecycle = state;
    _lifecycleSince = clock.now();
    switch (state) {
      case AppLifecycleState.resumed:
        widget.controller.setForeground(foreground: true);
      case AppLifecycleState.paused ||
          AppLifecycleState.hidden ||
          AppLifecycleState.detached:
        widget.controller.setForeground(foreground: false);
      case AppLifecycleState.inactive:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      alignment: Alignment.topLeft,
      children: <Widget>[
        for (final AccountSession session in _loaded)
          UncontrolledProviderScope(
            key: ObjectKey(session),
            container: session.container,
            child: identical(session, _active)
                ? widget.child
                : const SizedBox.shrink(),
          ),
      ],
    );
  }
}
