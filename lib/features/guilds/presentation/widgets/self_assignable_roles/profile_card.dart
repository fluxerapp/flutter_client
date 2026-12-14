import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/popout_card.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/popout_frame.dart';
import 'package:fluxer_app/material_ui.dart';

class SelfAssignableRolesProfileCard extends ConsumerWidget {
  const SelfAssignableRolesProfileCard({required this.guildId, super.key});

  static const double _kMaxHeight = 640;

  final String guildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? userId = ref.watch(currentUserIdProvider);
    if (userId == null || userId.isEmpty) {
      return const SizedBox.shrink();
    }
    return SizedBox(
      width: kUserProfilePopoutWidth,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: _kMaxHeight),
        child: UserProfilePopoutCard(
          userId: userId,
          guildId: guildId,
          onClose: () {},
          onOpenFullProfile: () => unawaited(
            FluxerUserProfileSheet.showFull(
              context,
              userId: userId,
              guildId: guildId,
            ),
          ),
        ),
      ),
    );
  }
}
