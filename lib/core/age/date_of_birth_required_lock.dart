import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/age/age_blocks_provider.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/date_of_birth_field.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

final GlobalKey<NavigatorState> dateOfBirthRequiredNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'dateOfBirthRequired');

class DateOfBirthRequiredLock extends ConsumerWidget {
  const DateOfBirthRequiredLock({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    final bool required =
        userId != null &&
        ref.watch(
          currentUserPrivateReadProvider(
            userId,
          ).select((UserPrivateResponse? u) => u?.dateOfBirthRequired ?? false),
        );
    if (!required) {
      return child;
    }
    return Navigator(
      key: dateOfBirthRequiredNavigatorKey,
      onGenerateRoute: (RouteSettings settings) => PageRouteBuilder<void>(
        settings: settings,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        pageBuilder: (_, _, _) => _DateOfBirthRequiredScreen(userId: userId),
      ),
    );
  }
}

class _DateOfBirthRequiredScreen extends ConsumerStatefulWidget {
  const _DateOfBirthRequiredScreen({required this.userId});

  final String userId;

  @override
  ConsumerState<_DateOfBirthRequiredScreen> createState() =>
      _DateOfBirthRequiredScreenState();
}

class _DateOfBirthRequiredScreenState
    extends ConsumerState<_DateOfBirthRequiredScreen> {
  int? _year;
  int? _month;
  int? _day;
  String? _error;

  Future<void> _submit() async {
    final String? dateOfBirth = formatDateOfBirth(_year, _month, _day);
    if (dateOfBirth == null) {
      return;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    setState(() => _error = null);
    try {
      final DateOfBirthUpdateResponse response = await ref
          .read(fluxerClientProvider)
          .users
          .setUserDateOfBirth(
            body: DateOfBirthUpdateRequest(dateOfBirth: dateOfBirth),
          );
      if (!mounted) {
        return;
      }
      ref
          .read(currentUserPrivateReadProvider(widget.userId).notifier)
          .apply(response.user);
      ref.read(gatewayConnectionProvider).invalidateSession();
    } on DioException catch (e) {
      if (!mounted) {
        return;
      }
      if (apiErrorCodeFromDioException(e) == 'ACCOUNT_BELOW_MINIMUM_AGE') {
        ref
            .read(ageBlocksProvider.notifier)
            .blockAfterRemoval(ref.read(activeInstanceProvider));
        await ref.read(accountManagerProvider.notifier).signOut(widget.userId);
        return;
      }
      talker.warning('[DateOfBirthRequiredLock] Submit failed: $e');
      setState(
        () => _error = userFacingErrorMessage(e, l10n.networkErrorMessage),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool complete = formatDateOfBirth(_year, _month, _day) != null;
    return Material(
      color: context.colors.backgroundPrimary,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DateOfBirthField(
                    year: _year,
                    month: _month,
                    day: _day,
                    errorText: _error,
                    onChanged: (int? year, int? month, int? day) =>
                        setState(() {
                          _year = year;
                          _month = month;
                          _day = day;
                        }),
                  ),
                  const SizedBox(height: 24),
                  FluxerButton.primary(
                    label: l10n.continueAction,
                    onPressedAsync: complete ? _submit : null,
                  ),
                  const SizedBox(height: 12),
                  FluxerButton.secondary(
                    label: l10n.signOut,
                    onPressedAsync: () => ref
                        .read(accountManagerProvider.notifier)
                        .signOut(widget.userId),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
