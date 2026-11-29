import 'package:fluxer_app/material_ui.dart';

class SettingsEdgeScrollClaims extends ChangeNotifier {
  final Map<Object, ScrollController> _controllers =
      <Object, ScrollController>{};
  bool _notifyScheduled = false;
  bool _disposed = false;

  ScrollController? get active =>
      _controllers.isEmpty ? null : _controllers.values.last;

  void claim(Object owner, ScrollController? controller) {
    if (_controllers[owner] == controller) {
      return;
    }
    final ScrollController? before = active;
    _controllers.remove(owner);
    if (controller != null) {
      _controllers[owner] = controller;
    }
    if (active != before) {
      _scheduleNotify();
    }
  }

  void _scheduleNotify() {
    if (_notifyScheduled) {
      return;
    }
    _notifyScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyScheduled = false;
      if (!_disposed) {
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
