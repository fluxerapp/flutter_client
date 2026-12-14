import 'dart:async';

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PremiumStoreWayCard extends StatefulWidget {
  const PremiumStoreWayCard({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    required this.url,
  });

  final IconData icon;
  final String title;
  final String body;
  final String url;

  @override
  State<PremiumStoreWayCard> createState() => _PremiumStoreWayCardState();
}

class _PremiumStoreWayCardState extends State<PremiumStoreWayCard> {
  bool _hovered = false;

  void _open() {
    unawaited(handleExternalLinkTap(context, widget.url));
  }

  @override
  Widget build(BuildContext context) {
    final bool compact = PremiumStorePageScope.sizeOf(context).width <= 352;
    return PremiumStoreCard(
      child: Padding(
        padding: compact
            ? const EdgeInsets.all(16)
            : const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: PhosphorIcon(
                widget.icon,
                size: 24,
                color: PremiumStorePageScope.iconColorOf(context),
              ),
            ),
            const SizedBox(height: 8),
            Semantics(
              link: true,
              label: widget.title,
              excludeSemantics: true,
              onTap: _open,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) => setState(() => _hovered = true),
                onExit: (_) => setState(() => _hovered = false),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _open,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Flexible(
                        child: Text(
                          widget.title,
                          style: context.textStyles.display
                              .copyWith(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                height: 1.4,
                                color: context.colors.textPrimary,
                              )
                              .copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: _hovered
                                    ? context.colors.textPrimary
                                    : context.colors.textPrimary.withValues(
                                        alpha: 0.35,
                                      ),
                              ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: PhosphorIcon(
                          PhosphorIconsBold.arrowSquareOut,
                          size: 16,
                          color: context.colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.body,
              style: context.textStyles.display.copyWith(
                fontSize: 15,
                color: context.colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
