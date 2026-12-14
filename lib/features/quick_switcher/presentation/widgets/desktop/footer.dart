import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/desktop/footer_code.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherDesktopFooter extends StatelessWidget {
  const QuickSwitcherDesktopFooter({super.key});

  static const List<String> _kPrefixes = <String>['@', '#', '!', '*'];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<String> labels = <String>[
      l10n.quickSwitcherSectionPeople,
      l10n.quickSwitcherSectionTextChannels,
      l10n.quickSwitcherSectionVoiceChannels,
      l10n.quickSwitcherSectionCommunities,
    ];
    final List<String> markers = <String>[
      for (int i = 0; i < _kPrefixes.length; i++) '\u{E000}$i\u{E001}',
    ];
    final String template = l10n.quickSwitcherFooterPrefixHint(
      markers[0],
      markers[1],
      markers[2],
      markers[3],
    );
    final TextStyle textStyle = context.textStyles.timestamp.copyWith(
      fontSize: 11,
      height: 20 / 11,
      fontWeight: FontWeight.w400,
      color: colors.textPrimaryMuted,
    );
    final List<InlineSpan> spans = <InlineSpan>[];
    final RegExp pattern = RegExp('\u{E000}(\\d)\u{E001}', unicode: true);
    int cursor = 0;
    for (final RegExpMatch match in pattern.allMatches(template)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: template.substring(cursor, match.start)));
      }
      final int index = int.parse(match.group(1)!);
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: FluxerTooltip(
            message: labels[index],
            child: QuickSwitcherFooterCode(symbol: _kPrefixes[index]),
          ),
        ),
      );
      cursor = match.end;
    }
    if (cursor < template.length) {
      spans.add(TextSpan(text: template.substring(cursor)));
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        border: Border(top: BorderSide(color: colors.backgroundModifierAccent)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text.rich(TextSpan(style: textStyle, children: spans)),
      ),
    );
  }
}
