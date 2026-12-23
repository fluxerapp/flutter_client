import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/instance_unavailable/actions.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/instance_unavailable/message.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/service_status_connection_footer.dart';
import 'package:fluxer_app/features/shell/providers/service_status/incident_provider.dart';
import 'package:fluxer_app/features/shell/providers/service_status/maintenance_provider.dart';
import 'package:fluxer_app/features/ui/background/starfield_background.dart';
import 'package:fluxer_app/features/ui/background/starfield_readable_content.dart';
import 'package:fluxer_app/features/ui/icons/instance_branding_image.dart'
    show InstanceBrandMark;
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';

const Duration kReconnectingScreenRetryInterval = Duration(seconds: 20);

class ReconnectingScreen extends ConsumerStatefulWidget {
  const ReconnectingScreen({super.key});

  @override
  ConsumerState<ReconnectingScreen> createState() => _ReconnectingScreenState();
}

class _ReconnectingScreenState extends ConsumerState<ReconnectingScreen> {
  static const double _kMaxContentWidth = 440;
  static const double _kBrandMarkSize = 72;

  Timer? _retryTimer;
  var _nudgeInFlight = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      unawaited(_nudgeConnection());
      unawaited(ref.read(serviceStatusIncidentReadProvider.notifier).refresh());
      unawaited(
        ref.read(serviceStatusMaintenanceReadProvider.notifier).refresh(),
      );
      _retryTimer = Timer.periodic(kReconnectingScreenRetryInterval, (_) {
        if (!mounted) {
          return;
        }
        unawaited(_nudgeConnection());
      });
    });
  }

  @override
  void dispose() {
    _retryTimer?.cancel();
    super.dispose();
  }

  Future<void> _nudgeConnection() async {
    if (_nudgeInFlight ||
        !ref.read(authStateProvider) ||
        !ref.read(gatewayHasAuthTokenProvider)) {
      return;
    }
    _nudgeInFlight = true;
    try {
      final GatewayConnection connection = ref.read(gatewayConnectionProvider);
      await nudgeGatewayConnectionReconnect(connection, forceReconnect: true);
    } on Exception catch (error, stackTrace) {
      talker.warning('[Gateway] Reconnect nudge failed', error, stackTrace);
    } finally {
      _nudgeInFlight = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<bool>(appUiForegroundProvider, (bool? previous, bool next) {
      if (previous == false && next) {
        unawaited(_nudgeConnection());
      }
    });
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: StarfieldBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _kMaxContentWidth),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: context.layout.s6),
                child: Column(
                  children: [
                    const Spacer(flex: 2),
                    const InstanceBrandMark(size: _kBrandMarkSize),
                    SizedBox(height: context.layout.s6),
                    StarfieldReadableContent(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const InstanceUnavailableMessage(),
                          SizedBox(height: context.layout.s6),
                          ServiceStatusConnectionFooter(
                            promptStyle: context.textStyles.bodySmall.copyWith(
                              color: context.colors.textPrimaryMuted,
                            ),
                            linkStyle: context.textStyles.bodySmall.copyWith(
                              color: context.colors.textLink,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(flex: 3),
                    InstanceUnavailableActions(onRetry: _nudgeConnection),
                    SizedBox(height: context.layout.s6),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
