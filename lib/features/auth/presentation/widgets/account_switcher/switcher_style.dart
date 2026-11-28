import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

const double kAccountSwitcherNarrowWidth = 672;
const double kAccountSwitcherMaxContentWidth = 1216;
const int kAccountSwitcherMaxColumns = 6;
const double kAccountSwitcherHoverScale = 1.04;
const double kAccountSwitcherViewRise = 12;
const double kAccountSwitcherCornerFraction = 0.22;
const double kAccountSwitcherNameGap = 14;
const double kAccountSwitcherSecondLineHeight = 18;
const double kAccountSwitcherSecondLineGap = 2;
const double kAccountSwitcherBadgeInset = -6;
const double kAccountSwitcherFocusOutset = 2;
const double kAccountSwitcherAddBorderWidth = 2;
const double kAccountSwitcherHeaderMaxWidth = 640;
const double kAccountSwitcherHeaderGap = 8;
const double kAccountSwitcherSublineGap = 4;
const double kAccountSwitcherKeyPadding = 5;
const EdgeInsets kAccountSwitcherGridPadding = EdgeInsets.fromLTRB(
  12,
  16,
  12,
  20,
);

const double kAccountSwitcherSearchHeight = 44;
const double kAccountSwitcherSearchMaxWidth = 352;
const double kAccountSwitcherSearchIconSize = 16;
const EdgeInsetsDirectional kAccountSwitcherSearchPadding =
    EdgeInsetsDirectional.only(start: 14, end: 16);

const Color kAccountSwitcherText = Color(0xFFFFFFFF);
const Color kAccountSwitcherTextMuted = Color(0x9EFFFFFF);
const Color kAccountSwitcherDashed = Color(0x5CFFFFFF);
const Color kAccountSwitcherSubtleFill = Color(0x14FFFFFF);
const Color kAccountSwitcherManageScrim = Color(0xA8000000);
const Color kAccountSwitcherSearchFillFocused = Color(0x1FFFFFFF);
const Color kAccountSwitcherSearchBorder = Color(0x2EFFFFFF);
const Color kAccountSwitcherSearchBorderFocused = Color(0x7AFFFFFF);

const double kAccountSwitcherExpiredAvatarOpacity = 0.7;
const List<double> _kLumaRow = <double>[0.2126, 0.7152, 0.0722, 0, 0];
const List<double> kAccountSwitcherExpiredAvatarMatrix = <double>[
  ..._kLumaRow,
  ..._kLumaRow,
  ..._kLumaRow,
  0,
  0,
  0,
  1,
  0,
];

bool _isNarrow(Size viewport) => viewport.width <= kAccountSwitcherNarrowWidth;

Color accountSwitcherStage(BuildContext context) =>
    fluxerCssColorMix(context.colors.backgroundPrimary, Colors.black, 0.3);

Color accountSwitcherBadgeSurface(BuildContext context) => fluxerCssColorMix(
  kAccountSwitcherText,
  accountSwitcherStage(context),
  0.14,
);

double accountSwitcherTileSize(Size viewport) => _isNarrow(viewport)
    ? (viewport.width * 0.26).clamp(92, 120)
    : (76 + viewport.width * 0.05).clamp(104, 156);

double accountSwitcherColumnGap(Size viewport) =>
    _isNarrow(viewport) ? 16 : (viewport.width * 0.02).clamp(16, 32);

double accountSwitcherRowGap(Size viewport) =>
    (viewport.height * 0.03).clamp(20, 36);

double accountSwitcherStageGap(Size viewport) =>
    (viewport.height * 0.025).clamp(16, 32);

EdgeInsets accountSwitcherPadding(Size viewport) => EdgeInsets.symmetric(
  horizontal: (viewport.width * 0.04).clamp(16, 48),
  vertical: (viewport.height * 0.05).clamp(24, 64),
);

double accountSwitcherTileCornerRadius(double tileSize) =>
    tileSize * kAccountSwitcherCornerFraction;

BorderRadius accountSwitcherTileRadius(double tileSize) =>
    BorderRadius.circular(accountSwitcherTileCornerRadius(tileSize));

double accountSwitcherStatusBadgeSize(double tileSize) =>
    (tileSize * 0.22).clamp(26, double.infinity);

double accountSwitcherInstanceBadgeSize(double tileSize) =>
    (tileSize * 0.3).clamp(28, double.infinity);

TextStyle accountSwitcherHeadingStyle(BuildContext context) {
  final Size viewport = MediaQuery.sizeOf(context);
  final double size = _isNarrow(viewport)
      ? 24
      : (17.6 + viewport.width * 0.014).clamp(24, 36);
  return context.textStyles.heading.copyWith(
    fontSize: size,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.01 * size,
    height: 1.2,
    color: kAccountSwitcherText,
  );
}

TextStyle accountSwitcherSublineStyle(
  BuildContext context, {
  Color color = kAccountSwitcherTextMuted,
}) => context.textStyles.bodyMedium.copyWith(
  fontSize: 15,
  height: 22 / 15,
  color: color,
);

TextStyle accountSwitcherNameStyle(
  BuildContext context, {
  Color color = kAccountSwitcherText,
}) => context.textStyles.label.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w600,
  height: 22 / 16,
  color: color,
);

TextStyle accountSwitcherSecondLineStyle(
  BuildContext context, {
  required bool danger,
}) => context.textStyles.bodySmall.copyWith(
  fontSize: 13,
  height: kAccountSwitcherSecondLineHeight / 13,
  color: danger
      ? fluxerCssColorMix(
          context.colors.statusDanger,
          kAccountSwitcherText,
          0.7,
        )
      : kAccountSwitcherTextMuted,
);
