import 'package:fluxer_app/features/voice/domain/desktop_tile_presentation.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/material_ui.dart';

typedef VoiceGridCardBuilder =
    Widget Function(VoiceGridTile tile, VoiceGridCardSlot slot);

class VoiceGridCardSlot {
  const VoiceGridCardSlot({
    this.isFocusMain = false,
    this.edgeToEdge = false,
    this.size = Size.zero,
    this.mediaKey,
    this.mediaIsElsewhere = false,
  }) : isFilmstrip = false,
       isStream = false,
       fillContainer = true,
       desktopPresentation = null;

  const VoiceGridCardSlot.stream({required this.size, required this.mediaKey})
    : isFocusMain = true,
      isFilmstrip = false,
      isStream = true,
      fillContainer = true,
      edgeToEdge = true,
      mediaIsElsewhere = false,
      desktopPresentation = null;

  const VoiceGridCardSlot.filmstrip({
    this.size = Size.zero,
    this.mediaKey,
    this.mediaIsElsewhere = false,
  }) : isFocusMain = false,
       isFilmstrip = true,
       isStream = false,
       fillContainer = false,
       edgeToEdge = false,
       desktopPresentation = null;

  const VoiceGridCardSlot.desktop(
    VoiceDesktopTilePresentation presentation, {
    this.size = Size.zero,
  }) : isFocusMain = presentation == VoiceDesktopTilePresentation.focusMain,
       isFilmstrip =
           presentation == VoiceDesktopTilePresentation.focusSecondary,
       isStream = false,
       fillContainer = true,
       edgeToEdge = false,
       mediaKey = null,
       mediaIsElsewhere = false,
       desktopPresentation = presentation;

  final bool isFocusMain;
  final bool isFilmstrip;
  final bool isStream;
  final bool fillContainer;
  final bool edgeToEdge;
  final Size size;
  final Key? mediaKey;
  final bool mediaIsElsewhere;
  final VoiceDesktopTilePresentation? desktopPresentation;

  VoiceGridCardSlot withMedia({required Key key, required bool isElsewhere}) =>
      isFilmstrip
      ? VoiceGridCardSlot.filmstrip(
          size: size,
          mediaKey: key,
          mediaIsElsewhere: isElsewhere,
        )
      : VoiceGridCardSlot(
          isFocusMain: isFocusMain,
          edgeToEdge: edgeToEdge,
          size: size,
          mediaKey: key,
          mediaIsElsewhere: isElsewhere,
        );

  bool get isDesktop => desktopPresentation != null;
}
