import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/voice_activity/card.dart';
import 'package:fluxer_app/features/profile/providers/user_voice_activity_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';

class UserProfileVoiceActivitySection extends ConsumerWidget {
  const UserProfileVoiceActivitySection({
    required this.userId,
    this.onNavigate,
    this.showAll = false,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final String userId;
  final VoidCallback? onNavigate;
  final bool showAll;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<VoiceState> activities = ref.watch(
      userVoiceActivityProvider(userId),
    );
    if (activities.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(padding: padding, child: _buildCards(context, activities));
  }

  Widget _buildCards(BuildContext context, List<VoiceState> activities) {
    final layout = context.layout;
    if (showAll) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          for (int i = 0; i < activities.length; i++) ...<Widget>[
            if (i > 0) SizedBox(height: layout.s2),
            UserProfileVoiceActivityCard(
              voiceState: activities[i],
              onNavigate: onNavigate,
            ),
          ],
        ],
      );
    }
    final int additional = activities.length - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        UserProfileVoiceActivityCard(
          voiceState: activities.first,
          onNavigate: onNavigate,
        ),
        if (additional > 0) ...<Widget>[
          SizedBox(height: layout.s1),
          Text(
            FluxerLocalizations.of(
              context,
            ).userProfileVoiceOtherCalls(additional),
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 12,
              color: context.colors.textTertiary,
            ),
          ),
        ],
      ],
    );
  }
}
