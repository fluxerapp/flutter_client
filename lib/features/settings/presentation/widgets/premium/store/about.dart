import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_frame.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/features/ui/text_link/fluxer_text_link.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

const String _kFounderName = 'Hampus Kraft';
const String _kFounderAvatar =
    'assets/images/plutonium/founder-hampus-kraft.webp';

class PremiumStoreAbout extends ConsumerWidget {
  const PremiumStoreAbout({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    final String? whyUrl = info.helpArticleUrl('why-plutonium');
    final double quoteSize = PremiumStorePageScope.sizeOf(context).width >= 640
        ? 20
        : 18;
    final TextStyle linkStyle = context.textStyles.display.copyWith(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: context.colors.textPrimary,
    );
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: PremiumStorePanelFrame.kWidth,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomPaint(
                painter: _BubblePainter(
                  fill: PremiumStoreCard.surfaceColor(context),
                  edge: context.colors.backgroundModifierAccent,
                  rtl: Directionality.of(context) == TextDirection.rtl,
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
                  child: Text(
                    l10n.premiumPageAboutCompany,
                    style: context.textStyles.display.copyWith(
                      fontSize: quoteSize,
                      height: 1.6,
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              MergeSemantics(
                child: Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        _kFounderAvatar,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                        excludeFromSemantics: true,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _kFounderName,
                            style: context.textStyles.display.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              height: 1.35,
                              color: context.colors.textPrimary,
                            ),
                          ),
                          Text(
                            l10n.premiumPageAboutFounderRole,
                            style: context.textStyles.display.copyWith(
                              fontSize: 14,
                              height: 1.35,
                              color: context.colors.textTertiary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (whyUrl != null) ...[
                const SizedBox(height: 20),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FluxerTextLink(
                    text: l10n.premiumPageAboutLink(
                      info.productName,
                      info.premiumProductName,
                    ),
                    url: whyUrl,
                    style: linkStyle,
                    color: context.colors.textPrimary,
                    underline: true,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _BubblePainter extends CustomPainter {
  const _BubblePainter({
    required this.fill,
    required this.edge,
    required this.rtl,
  });

  final Color fill;
  final Color edge;
  final bool rtl;

  static const double _kTail = 14;
  static const double _kTailInset = 24;

  @override
  void paint(Canvas canvas, Size size) {
    final RRect body = RRect.fromRectAndRadius(
      (Offset.zero & size).deflate(0.5),
      const Radius.circular(PremiumStoreCard.kRadius - 0.5),
    );
    const double reach = _kTail / 2 * 1.41421356;
    final double centreY = size.height + 0.5;
    final double x = rtl ? size.width - _kTailInset : _kTailInset;
    final Path tail = Path()
      ..moveTo(x, centreY - reach)
      ..lineTo(x + reach, centreY)
      ..lineTo(x, centreY + reach)
      ..lineTo(x - reach, centreY)
      ..close();
    final Path shape = Path.combine(
      PathOperation.union,
      Path()..addRRect(body),
      tail,
    );
    canvas
      ..drawPath(shape, Paint()..color = fill)
      ..drawPath(
        shape,
        Paint()
          ..color = edge
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
  }

  @override
  bool shouldRepaint(_BubblePainter oldDelegate) {
    return oldDelegate.fill != fill ||
        oldDelegate.edge != edge ||
        oldDelegate.rtl != rtl;
  }
}
