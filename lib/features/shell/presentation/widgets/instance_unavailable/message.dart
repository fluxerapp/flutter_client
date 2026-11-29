import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_maintenance_active_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/domain/service_status_maintenance.dart';
import 'package:fluxer_app/features/shell/providers/service_status/service_status_maintenance_provider.dart';
import 'package:fluxer_app/features/shell/utils/maintenance_expected_end.dart';
import 'package:fluxer_app/features/ui/text_link/fluxer_text_link.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class InstanceUnavailableMessage extends ConsumerWidget {
  const InstanceUnavailableMessage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String domain = ref.watch(activeInstanceDisplayDomainProvider);
    final ServiceStatusMaintenance? maintenance =
        ref.watch(instanceMaintenanceActiveProvider)
        ? ref.watch(serviceStatusMaintenanceReadProvider)
        : null;
    final String? expectedBack = maintenance == null
        ? null
        : maintenanceExpectedEndLabel(
            maintenance: maintenance,
            locale: Localizations.localeOf(context),
            now: clock.now(),
          );
    final String? detailsUrl = maintenance?.url.trim();
    final TextStyle bodyStyle = context.textStyles.bodyMedium.copyWith(
      color: context.colors.textSecondary,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          maintenance != null
              ? l10n.instanceMaintenanceTitle
              : l10n.instanceUnavailableTitle(domain),
          style: context.textStyles.heading,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.layout.s3),
        Text(
          maintenance != null
              ? l10n.instanceMaintenanceBody(domain)
              : l10n.instanceUnavailableBody,
          style: bodyStyle,
          textAlign: TextAlign.center,
        ),
        if (expectedBack != null) ...[
          SizedBox(height: context.layout.s2),
          Text(
            l10n.instanceMaintenanceExpectedBack(expectedBack),
            style: bodyStyle.copyWith(color: context.colors.textPrimary),
            textAlign: TextAlign.center,
          ),
        ],
        if (detailsUrl != null && detailsUrl.isNotEmpty) ...[
          SizedBox(height: context.layout.s4),
          FluxerTextLink(
            text: l10n.instanceMaintenanceDetails,
            url: detailsUrl,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textLink,
            ),
          ),
        ],
      ],
    );
  }
}
