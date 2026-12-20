import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/instance_icon.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/picture.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/tone.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountRailAvatar extends StatelessWidget {
  const AccountRailAvatar({
    required this.entry,
    required this.tone,
    required this.hovered,
    this.showsInstance = false,
    this.sharesInstance = false,
    super.key,
  });

  static const double kSize = 36;
  static const double _kAccountMark = 18;
  static const double _kHoverSpread = 4;
  static const double _kDimmedOpacity = 0.72;
  static const int _kMaxBadge = 9;

  final AccountEntry entry;
  final AccountRailTone tone;
  final bool hovered;
  final bool showsInstance;
  final bool sharesInstance;

  Widget? _buildMark() {
    if (entry.loadState == AccountLoadState.failed) {
      return _RingedMark(
        tone: tone,
        icon: PhosphorIconsFill.warningCircle,
        iconSize: 12,
        iconColor: tone.stopped,
      );
    }
    return entry.callSince == null
        ? null
        : _RingedMark(
            tone: tone,
            icon: PhosphorIconsFill.speakerHigh,
            iconSize: 10,
            iconColor: tone.voice,
          );
  }

  Widget _buildBadge() {
    return PositionedDirectional(
      end: -8,
      bottom: -6,
      child: Container(
        constraints: const BoxConstraints(minWidth: 16),
        height: 16,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: tone.badge,
          borderRadius: BorderRadius.circular(8),
          boxShadow: <BoxShadow>[
            BoxShadow(color: tone.background, spreadRadius: 2),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          formatBadgeCount(entry.mentionCount, max: _kMaxBadge),
          textDirection: TextDirection.ltr,
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            color: tone.text,
            fontSize: 11,
            height: 1,
            fontWeight: FontWeight.w600,
            fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool dimmed = entry.isDimmed;
    return SizedBox.square(
      dimension: kSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: dimmed
                    ? Color.lerp(tone.background, tone.avatar, _kDimmedOpacity)
                    : tone.avatar,
                boxShadow: <BoxShadow>[
                  if (hovered)
                    BoxShadow(color: tone.hover, spreadRadius: _kHoverSpread),
                ],
              ),
              child: Opacity(
                opacity: dimmed ? _kDimmedOpacity : 1,
                child: showsInstance
                    ? AccountRailInstanceIcon(
                        account: entry.account,
                        tone: tone,
                      )
                    : AccountRailPicture(
                        account: entry.account,
                        tone: tone,
                        size: kSize,
                      ),
              ),
            ),
          ),
          if (showsInstance && sharesInstance)
            PositionedDirectional(
              start: -4,
              bottom: -4,
              child: Opacity(
                opacity: dimmed ? _kDimmedOpacity : 1,
                child: Container(
                  width: _kAccountMark,
                  height: _kAccountMark,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: tone.avatar,
                    boxShadow: <BoxShadow>[
                      BoxShadow(color: tone.background, spreadRadius: 2),
                    ],
                  ),
                  child: AccountRailPicture(
                    account: entry.account,
                    tone: tone,
                    size: _kAccountMark,
                  ),
                ),
              ),
            ),
          if (_buildMark() case final Widget mark)
            PositionedDirectional(end: -4, top: -4, child: mark),
          if (entry.mentionCount > 0) _buildBadge(),
        ],
      ),
    );
  }
}

class _RingedMark extends StatelessWidget {
  const _RingedMark({
    required this.tone,
    required this.icon,
    required this.iconSize,
    required this.iconColor,
  });

  final AccountRailTone tone;
  final PhosphorIconData icon;
  final double iconSize;
  final Color iconColor;

  @override
  Widget build(BuildContext context) => Container(
    width: 16,
    height: 16,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: tone.badge,
      boxShadow: <BoxShadow>[
        BoxShadow(color: tone.background, spreadRadius: 3),
      ],
    ),
    child: PhosphorIcon(icon, size: iconSize, color: iconColor),
  );
}
