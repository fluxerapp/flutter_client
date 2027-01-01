import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/voice_participant_row/status_icons.dart';
import 'package:fluxer_app/shared/icons/fluxer_icons_fill.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../../../helpers/pump_fluxer_app.dart';

void main() {
  for (final bool desktop in <bool>[true, false]) {
    testWidgets('marks who speaks with priority, desktop: $desktop', (
      WidgetTester tester,
    ) async {
      Future<int> megaphones({required bool hasPriority}) async {
        await tester.pumpWidget(
          pumpFluxerApp(
            child: VoiceParticipantStatusIcons(
              selfVideo: false,
              showMic: false,
              micDanger: false,
              showDeaf: false,
              deafDanger: false,
              selfStream: false,
              hasPriority: hasPriority,
              desktop: desktop,
            ),
          ),
        );
        return tester
            .widgetList<PhosphorIcon>(find.byType(PhosphorIcon))
            .where(
              (PhosphorIcon icon) =>
                  icon.icon == PhosphorIconsFill.megaphoneSimple,
            )
            .length;
      }

      expect(await megaphones(hasPriority: true), 1);
      expect(await megaphones(hasPriority: false), 0);
    });

    testWidgets('marks who is deafened, desktop: $desktop', (
      WidgetTester tester,
    ) async {
      for (final bool deafened in <bool>[true, false]) {
        await tester.pumpWidget(
          pumpFluxerApp(
            child: VoiceParticipantStatusIcons(
              selfVideo: false,
              showMic: false,
              micDanger: false,
              showDeaf: deafened,
              deafDanger: false,
              selfStream: false,
              desktop: desktop,
            ),
          ),
        );
        expect(
          find.byIcon(FluxerIconsFill.headphonesSlash),
          deafened ? findsOneWidget : findsNothing,
        );
      }
    });
  }
}
