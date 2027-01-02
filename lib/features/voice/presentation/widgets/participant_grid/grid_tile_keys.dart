import 'package:fluxer_app/material_ui.dart';

class VoiceGridTileKeys {
  final Map<String, GlobalKey> _keys = <String, GlobalKey>{};

  Key of(String tileId) => _keys.putIfAbsent(tileId, GlobalKey.new);

  RenderObject? renderObjectOf(String tileId) =>
      _keys[tileId]?.currentContext?.findRenderObject();

  void release(String tileId) => _keys.remove(tileId);

  void retain(Set<String> tileIds) =>
      _keys.removeWhere((String tileId, _) => !tileIds.contains(tileId));
}
