import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart' as sdk;

@immutable
class FavoritesPickerView {
  const FavoritesPickerView.ofKind(sdk.FavoriteKind this.kind) : recent = false;

  const FavoritesPickerView._({this.recent = false}) : kind = null;

  static const FavoritesPickerView all = FavoritesPickerView._();
  static const FavoritesPickerView recentlyUsed = FavoritesPickerView._(
    recent: true,
  );

  final sdk.FavoriteKind? kind;
  final bool recent;

  bool get isAll => kind == null && !recent;

  @override
  bool operator ==(Object other) =>
      other is FavoritesPickerView &&
      other.kind == kind &&
      other.recent == recent;

  @override
  int get hashCode => Object.hash(kind, recent);
}
