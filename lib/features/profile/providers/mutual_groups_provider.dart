import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderFamily;
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';

bool _isMutualGroup(DmConversation dm, String userId) =>
    dm.isGroup && dm.remoteRecipientIds.contains(userId);

final ProviderFamily<List<DmConversation>, String>
mutualGroupsProvider = Provider.family<List<DmConversation>, String>((
  Ref ref,
  String userId,
) {
  ref.watch(
    dmViewModelProvider.select(
      (DmViewState state) => <String>[
        for (final DmConversation dm in state.conversations)
          if (_isMutualGroup(dm, userId))
            '${dm.id}:${dm.name}:${dm.icon}:${dm.remoteRecipientIds.length}',
      ].join('|'),
    ),
  );
  return <DmConversation>[
    for (final DmConversation dm in ref.read(dmViewModelProvider).conversations)
      if (_isMutualGroup(dm, userId)) dm,
  ];
});
