import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String chatWallpaperPresetName(FluxerLocalizations l10n, String id) {
  return switch (id) {
    'slate' => l10n.settingsWallpaperPresetSlate,
    'navy' => l10n.settingsWallpaperPresetNavy,
    'forest' => l10n.settingsWallpaperPresetForest,
    'burgundy' => l10n.settingsWallpaperPresetBurgundy,
    'plum' => l10n.settingsWallpaperPresetPlum,
    'teal' => l10n.settingsWallpaperPresetTeal,
    'charcoal' => l10n.settingsWallpaperPresetCharcoal,
    'indigo' => l10n.settingsWallpaperPresetIndigo,
    'dusk' => l10n.settingsWallpaperPresetDusk,
    'ocean' => l10n.settingsWallpaperPresetOcean,
    'ember' => l10n.settingsWallpaperPresetEmber,
    'aurora' => l10n.settingsWallpaperPresetAurora,
    'midnight' => l10n.settingsWallpaperPresetMidnight,
    'grape' => l10n.settingsWallpaperPresetGrape,
    _ => id,
  };
}
