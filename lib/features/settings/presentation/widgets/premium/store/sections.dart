import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/legal_links.dart';
import 'package:fluxer_app/core/premium/plutonium_store_gate.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/about.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/content.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/free.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/perks.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/support.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreSections extends ConsumerWidget {
  const PremiumStoreSections({this.closing, super.key});

  final String? closing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    final bool selfHosted = info.selfHosted;
    final bool wide = PremiumStorePageScope.sizeOf(context).width >= 768;
    final double gap = wide ? 72 : 56;
    final String? closing = this.closing;
    final TextStyle legal = context.textStyles.display.copyWith(
      fontSize: 13,
      color: context.colors.textTertiary,
    );
    final List<Widget> sections = [
      if (info.official) const PremiumStoreAbout(),
      const PremiumStorePerks(),
      if (!selfHosted) const PremiumStoreFree(),
      if (isPremiumExternalSupportVisible() &&
          (info.operatorPassUrl != null || info.donateUrl != null))
        const PremiumStoreSupport(),
      if (closing != null)
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 576),
            child: Text(
              closing,
              textAlign: TextAlign.center,
              style: context.textStyles.display.copyWith(
                fontSize: 18,
                height: 1.55,
                color: context.colors.textSecondary,
              ),
            ),
          ),
        ),
    ];
    return PremiumStoreContent(
      top: wide ? 40 : 32,
      bottom: MediaQuery.paddingOf(context).bottom + (wide ? 48 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < sections.length; i++) ...[
            if (i > 0) SizedBox(height: gap),
            sections[i],
          ],
          SizedBox(height: wide ? 32 : 24),
          InstanceLegalLinks(
            linkStyle: legal.copyWith(
              color: context.colors.textSecondary,
              decoration: TextDecoration.underline,
            ),
            baseStyle: legal,
          ),
        ],
      ),
    );
  }
}
