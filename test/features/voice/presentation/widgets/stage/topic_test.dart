import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/checkbox/fluxer_checkbox.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/frame.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/stage_widget_test_harness.dart';
import '../../../../../helpers/test_l10n.dart';

class _PendingChannelsApi implements ChannelsApi {
  final Completer<StageInstanceResponse> response =
      Completer<StageInstanceResponse>();

  @override
  Future<StageInstanceResponse> updateStageInstance({
    required String channelId,
    StageInstanceUpdateRequest? body,
  }) => response.future;

  @override
  Object? noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PendingClient extends FluxerClient {
  _PendingClient(this._channels) : super(Dio());

  final ChannelsApi _channels;

  @override
  ChannelsApi get channels => _channels;
}

const StageInstanceResponse _kSavedStage = StageInstanceResponse(
  id: 's1',
  guildId: 'g1',
  channelId: 'c1',
  topic: kStageTestTopic,
  privacyLevel: StageInstancePrivacyLevelSchema.guildOnly,
  discoverableDisabled: true,
  guildScheduledEventId: null,
);

const Key _kPageKey = Key('topic-page');
const Key _kCoverKey = Key('cover-page');

Future<NavigatorState> _submitTopicFromPage(
  WidgetTester tester,
  _PendingChannelsApi api,
) async {
  useStageTestView(tester);
  await pumpStageTestWidget(
    tester,
    role: StageRole.speaker,
    overrides: <Override>[
      fluxerClientProvider.overrideWithValue(_PendingClient(api)),
    ],
    child: const SizedBox.shrink(),
  );
  final NavigatorState navigator =
      tester.state<NavigatorState>(find.byType(Navigator))..push<void>(
        MaterialPageRoute<void>(
          builder: (BuildContext _) => Scaffold(
            key: _kPageKey,
            body: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? _) =>
                  TextButton(
                    onPressed: () => showVoiceStageTopic(
                      context,
                      ref,
                      channel: kStageTestChannel,
                      mode: StageTopicMode.edit,
                    ),
                    child: const Text('open'),
                  ),
            ),
          ),
        ),
      );
  await tester.pumpAndSettle();
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  await tester.tap(find.text(testL10n.stageSaveTopic));
  await tester.pump();
  return navigator;
}

void main() {
  testWidgets('topic sheet insets its content on a phone', (
    WidgetTester tester,
  ) async {
    await openStageTestSheet(
      tester,
      (BuildContext context, WidgetRef ref) => showVoiceStageTopic(
        context,
        ref,
        channel: kStageTestChannel,
        mode: StageTopicMode.edit,
      ),
    );
    expect(tester.takeException(), isNull);
    expect(
      tester.getTopLeft(find.byType(EditableText)).dx,
      greaterThanOrEqualTo(16),
    );
    expect(tester.getTopLeft(find.text('Save')).dx, greaterThanOrEqualTo(16));
  });

  testWidgets('saving closes the topic sheet and keeps the page', (
    WidgetTester tester,
  ) async {
    final _PendingChannelsApi api = _PendingChannelsApi();
    await _submitTopicFromPage(tester, api);
    expect(find.byType(VoiceStageTopicFields), findsOneWidget);
    api.response.complete(_kSavedStage);
    await tester.pumpAndSettle();
    expect(find.byType(VoiceStageTopicFields), findsNothing);
    expect(find.byKey(_kPageKey), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dismissing while saving does not close the page below', (
    WidgetTester tester,
  ) async {
    final _PendingChannelsApi api = _PendingChannelsApi();
    final NavigatorState navigator = await _submitTopicFromPage(tester, api);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(find.byType(VoiceStageTopicFields), findsNothing);
    api.response.complete(_kSavedStage);
    await tester.pumpAndSettle();
    expect(find.byKey(_kPageKey), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('saving under another page only removes the topic sheet', (
    WidgetTester tester,
  ) async {
    final _PendingChannelsApi api = _PendingChannelsApi();
    final NavigatorState navigator = await _submitTopicFromPage(tester, api);
    navigator.push<void>(
      MaterialPageRoute<void>(
        builder: (BuildContext _) => const Scaffold(key: _kCoverKey),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    api.response.complete(_kSavedStage);
    await tester.pumpAndSettle();
    expect(find.byKey(_kCoverKey), findsOneWidget);
    expect(
      find.byType(VoiceStageTopicFields, skipOffstage: false),
      findsNothing,
    );
    navigator.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(_kPageKey), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final Size size in <Size>[const Size(375, 812), const Size(1024, 768)]) {
    testWidgets('going live on touch uses a bottom sheet at $size', (
      WidgetTester tester,
    ) async {
      useStageTestView(tester, size);
      await pumpStageTestWidget(
        tester,
        role: StageRole.audience,
        child: Consumer(
          builder: (BuildContext context, WidgetRef ref, Widget? _) =>
              TextButton(
                onPressed: () => showVoiceStageTopic(
                  context,
                  ref,
                  channel: kStageTestChannel,
                  mode: StageTopicMode.start,
                ),
                child: const Text('open'),
              ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(VoiceStageDialogSheet), findsOneWidget);
      expect(find.byType(VoiceStageDialogFrame), findsNothing);
      expect(find.byType(FluxerBottomSheetDragHandle), findsOneWidget);
      expect(find.byType(FluxerCheckbox), findsOneWidget);
      expect(
        tester.getBottomLeft(find.byType(VoiceStageDialogSheet)).dy,
        greaterThan(size.height * 0.6),
      );
    });
  }
}
