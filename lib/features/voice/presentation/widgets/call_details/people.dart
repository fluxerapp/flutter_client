import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/steady_swap.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/verify_encryption/modal.dart';
import 'package:fluxer_app/features/voice/utils/participant/call_member_display.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

class CallPeople extends StatelessWidget {
  const CallPeople({required this.people, super.key});

  static const double _kHeadingGap = 8;
  static const double _kGap = 4;

  final List<PersonPrivacy> people;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: _kGap,
    children: <Widget>[
      Padding(
        padding: const EdgeInsets.only(bottom: _kHeadingGap - _kGap),
        child: Semantics(
          header: true,
          child: Text(
            FluxerLocalizations.of(context).voicePrivacyPeople,
            style: context.textStyles.smallText.copyWith(
              fontSize: 12,
              height: 16 / 12,
              fontWeight: FontWeight.w600,
              color: context.colors.textSecondary,
            ),
          ),
        ),
      ),
      for (final PersonPrivacy person in people)
        _Person(key: ValueKey<String>(person.connectionId), person: person),
    ],
  );
}

class _Person extends ConsumerWidget {
  const _Person({required this.person, super.key});

  static const double _kAvatarSize = 20;
  static const double _kGap = 8;
  static const double _kMinHeight = 32;

  final PersonPrivacy person;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final GuildUserDisplay? display = watchCallMemberDisplay(
      ref,
      person.userId,
    );
    final String name = display?.displayName ?? l10n.voicePrivacyCallMember;
    return MergeSemantics(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: usesDesktopPointerUi(context)
              ? _kMinHeight
              : kMinInteractiveDimension,
        ),
        child: Row(
          spacing: _kGap,
          children: <Widget>[
            ExcludeSemantics(
              child: FluxerAvatar.user(
                userId: person.userId,
                imageUrl: display?.avatarUrl,
                fallbackText: name,
                avatarColor: display?.avatarColor,
                size: _kAvatarSize,
                showStatus: false,
              ),
            ),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.bodyMedium.copyWith(
                  fontSize: 14,
                  height: 20 / 14,
                  fontWeight: FontWeight.w500,
                  color: context.colors.textPrimary,
                ),
              ),
            ),
            SteadySwap(
              showsSecond: person.isVerified,
              first: FluxerButton.secondary(
                label: l10n.voiceVerifyAction,
                size: FluxerButtonSize.compact,
                fitContent: true,
                onPressed: () => unawaited(
                  showVerifyEncryption(
                    context,
                    person: person,
                    displayName: name,
                  ),
                ),
              ),
              second: const _Verified(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Verified extends StatelessWidget {
  const _Verified();

  static const double _kIconSize = 12;
  static const double _kGap = 4;

  @override
  Widget build(BuildContext context) {
    final Color color = context.colors.statusOnline;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: _kGap,
      children: <Widget>[
        PhosphorIcon(PhosphorIconsBold.check, size: _kIconSize, color: color),
        Text(
          FluxerLocalizations.of(context).voiceVerified,
          style: context.textStyles.smallText.copyWith(
            fontSize: 12,
            height: 16 / 12,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}
