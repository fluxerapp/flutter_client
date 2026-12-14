import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_banner_action.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/banner_button.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreBanner extends StatelessWidget {
  const PremiumStoreBanner({
    required this.shown,
    required this.artAsset,
    required this.title,
    this.status,
    this.action,
    super.key,
  });

  static const double kMinHeight = 56;
  static const Duration _kTime = Duration(milliseconds: 220);
  static const Cubic _kEase = Cubic(0.22, 1, 0.36, 1);

  final bool shown;
  final String artAsset;
  final String title;
  final String? status;
  final PremiumBannerAction? action;

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    final Duration duration = reduceMotion ? Duration.zero : _kTime;
    final double pageWidth = PremiumStorePageScope.sizeOf(context).width;
    final double gutter = PremiumStorePageScope.gutterFor(pageWidth);
    final PremiumBannerAction? action = this.action;
    final String? status = pageWidth <= 352 ? null : this.status;

    return IgnorePointer(
      ignoring: !shown,
      child: ExcludeSemantics(
        excluding: !shown,
        child: AnimatedSlide(
          offset: shown ? Offset.zero : const Offset(0, -1),
          duration: duration,
          curve: _kEase,
          child: AnimatedOpacity(
            opacity: shown ? 1 : 0,
            duration: duration,
            curve: _kEase,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: PremiumStoreCard.surfaceColor(context),
                border: Border(
                  bottom: BorderSide(
                    color: context.colors.backgroundModifierAccent,
                  ),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x29000000),
                    offset: Offset(0, 4),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: PremiumStorePageScope.contentMaxFor(pageWidth),
                    minHeight: kMinHeight,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: gutter,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          artAsset,
                          width: 28,
                          height: 28,
                          fit: BoxFit.contain,
                          excludeFromSemantics: true,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Wrap(
                            crossAxisAlignment: WrapCrossAlignment.end,
                            spacing: 10,
                            children: [
                              Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textStyles.display.copyWith(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  height: 1.25,
                                  color: context.colors.textPrimary,
                                ),
                              ),
                              if (status != null)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 1),
                                  child: Text(
                                    status,
                                    maxLines: 1,
                                    style: context.textStyles.display.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      height: 1.25,
                                      color: context.colors.textSecondary,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        if (action != null) ...[
                          const SizedBox(width: 12),
                          PremiumStoreBannerButton(action: action),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
