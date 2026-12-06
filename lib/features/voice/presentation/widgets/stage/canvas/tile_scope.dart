import 'package:fluxer_app/material_ui.dart';

class VoiceStageTileScope extends InheritedWidget {
  const VoiceStageTileScope({
    required this.stream,
    required this.moderator,
    required super.child,
    super.key,
  });

  final bool stream;
  final bool moderator;

  static VoiceStageTileScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<VoiceStageTileScope>();

  @override
  bool updateShouldNotify(VoiceStageTileScope oldWidget) =>
      stream != oldWidget.stream || moderator != oldWidget.moderator;
}
