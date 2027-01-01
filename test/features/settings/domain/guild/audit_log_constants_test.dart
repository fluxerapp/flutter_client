import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/domain/guild/audit_log_constants.dart';
import 'package:fluxer_dart/export.dart';

import '../../../../helpers/test_l10n.dart';

const List<AuditLogActionType> _threadActions = <AuditLogActionType>[
  AuditLogActionType.threadCreate,
  AuditLogActionType.threadUpdate,
  AuditLogActionType.threadDelete,
];

const List<AuditLogActionType> _soundboardActions = <AuditLogActionType>[
  AuditLogActionType.soundboardSoundCreate,
  AuditLogActionType.soundboardSoundUpdate,
  AuditLogActionType.soundboardSoundDelete,
];

void main() {
  test('thread actions are filterable', () {
    expect(
      GuildAuditLogConstants.filterableActions(
        soundboardEnabled: false,
      ).where(_threadActions.contains),
      _threadActions,
    );
  });

  test('soundboard actions are filterable only with the soundboard on', () {
    expect(
      GuildAuditLogConstants.filterableActions(
        soundboardEnabled: true,
      ).where(_soundboardActions.contains),
      _soundboardActions,
    );
    expect(
      GuildAuditLogConstants.filterableActions(
        soundboardEnabled: false,
      ).where(_soundboardActions.contains),
      isEmpty,
    );
  });

  test('soundboard actions have their own target, kinds and labels', () {
    for (final AuditLogActionType action in _soundboardActions) {
      expect(
        GuildAuditLogConstants.getTargetType(action),
        AuditLogTargetType.soundboardSound,
      );
    }
    expect(
      _soundboardActions.map(GuildAuditLogConstants.getActionKind),
      <AuditLogActionKind>[
        AuditLogActionKind.create,
        AuditLogActionKind.update,
        AuditLogActionKind.delete,
      ],
    );
    expect(
      _soundboardActions.map(
        (AuditLogActionType action) =>
            GuildAuditLogConstants.getActionLabel(action, testL10n),
      ),
      <String>[
        testL10n.auditLogActionSoundboardSoundCreate,
        testL10n.auditLogActionSoundboardSoundUpdate,
        testL10n.auditLogActionSoundboardSoundDelete,
      ],
    );
  });

  test(
    'thread actions target channels with create, update and delete kinds',
    () {
      for (final AuditLogActionType action in _threadActions) {
        expect(
          GuildAuditLogConstants.getTargetType(action),
          AuditLogTargetType.channel,
        );
      }
      expect(
        GuildAuditLogConstants.getActionKind(AuditLogActionType.threadCreate),
        AuditLogActionKind.create,
      );
      expect(
        GuildAuditLogConstants.getActionKind(AuditLogActionType.threadUpdate),
        AuditLogActionKind.update,
      );
      expect(
        GuildAuditLogConstants.getActionKind(AuditLogActionType.threadDelete),
        AuditLogActionKind.delete,
      );
    },
  );
}
