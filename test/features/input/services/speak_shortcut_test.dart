import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/focused_message_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/services/keybind_handlers.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/open_test_device_database.dart';
import '../../../helpers/test_l10n.dart';

final Message _message = Message(
  id: 'm1',
  channelId: 'c1',
  authorId: 'u1',
  authorName: 'author',
  content: 'hello',
  timestamp: DateTime.utc(2026),
);

class _Chat extends ChatViewModel {
  @override
  ChatViewState build() => ChatViewState(
    channelId: 'c1',
    messages: <Message>[_message],
    replyingTo: null,
    replyMentioning: false,
    editingMessage: null,
    messageText: '',
    scrollToBottomSignal: 0,
    isLoading: false,
    isSyncingMessages: false,
    isLoadingMore: false,
    isLoadingNewer: false,
    hasMoreMessages: false,
    hasMoreNewerMessages: false,
    errorMessage: null,
  );
}

class _Tts extends FluxerTtsService {
  _Tts({required this.supported});

  final bool supported;
  final List<String> spoken = <String>[];

  @override
  FluxerTtsSpeakingState build() => const FluxerTtsSpeakingState();

  @override
  Future<bool> isSupported() async => supported;

  @override
  Future<void> speakMessage({
    required Message message,
    required double rate,
    String? locale,
  }) async => spoken.add(message.id);
}

void main() {
  Future<ProviderContainer> invokeSpeak(WidgetTester tester, _Tts tts) async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
        chatViewModelProvider.overrideWith(_Chat.new),
        fluxerTtsServiceProvider.overrideWith(() => tts),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          home: Consumer(
            builder: (BuildContext context, WidgetRef ref, _) {
              registerKeybindHandlers(ref: ref, context: context);
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
    container
        .read(focusedMessageProvider.notifier)
        .focus(messageId: 'm1', channelId: 'c1');
    expect(
      await container
          .read(keybindHandlerRegistryProvider)
          .invoke(KeybindAction.messageSpeak),
      isTrue,
    );
    return container;
  }

  testWidgets('says so when the platform cannot speak', (
    WidgetTester tester,
  ) async {
    final _Tts tts = _Tts(supported: false);
    final ProviderContainer container = await invokeSpeak(tester, tts);

    expect(tts.spoken, isEmpty);
    expect(
      container.read(toastProvider).map((ToastEntry e) => e.toast.message),
      <String>[testL10n.accessibilityTtsUnsupportedDescription],
    );
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('speaks the focused message', (WidgetTester tester) async {
    final _Tts tts = _Tts(supported: true);
    final ProviderContainer container = await invokeSpeak(tester, tts);

    expect(tts.spoken, <String>['m1']);
    expect(container.read(toastProvider), isEmpty);
  });
}
