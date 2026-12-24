import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/features/voice/domain/stage_limits.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

String stageTopicFromChannelTopic(String? text) {
  final String normalized = (text ?? '').replaceAll(RegExp(r'\s+'), ' ').trim();
  final StringBuffer topic = StringBuffer();
  for (final int rune in normalized.runes) {
    final String character = String.fromCharCode(rune);
    if (topic.length + character.length > StageLimits.topicMax) {
      break;
    }
    topic.write(character);
  }
  return topic.toString().trim();
}

class VoiceStageTopicFormController extends ChangeNotifier {
  VoiceStageTopicFormController({
    required this.mode,
    required this.channelId,
    required this.commands,
    required this.canNotify,
    required String initialTopic,
    this.guildId,
    this.isDrafting,
    this.notifyEveryone = false,
    this.onSaved,
  }) : topic = TextEditingController(text: initialTopic);

  final StageTopicMode mode;
  final String channelId;
  final StageCommands commands;
  final bool canNotify;
  final TextEditingController topic;
  final void Function(String topic, bool? notifyEveryone)? onSaved;
  final String? guildId;
  final bool Function()? isDrafting;
  bool notifyEveryone;
  bool submitting = false;
  String? error;
  bool _disposed = false;

  int get topicLength => topic.text.trim().length;

  bool get hasTopic => topicLength >= StageLimits.topicMin;

  void setNotifyEveryone(bool value) {
    notifyEveryone = value;
    notifyListeners();
  }

  void clearError() {
    if (error == null) {
      return;
    }
    error = null;
    notifyListeners();
  }

  String? _validate(FluxerLocalizations l10n) {
    final int length = topicLength;
    if (length < StageLimits.topicMin) {
      return l10n.stageTopicRequired;
    }
    if (length > StageLimits.topicMax) {
      return l10n.stageTopicTooLong(StageLimits.topicMax);
    }
    return null;
  }

  Future<bool> submit(FluxerLocalizations l10n) async {
    if (submitting) {
      return false;
    }
    final String? invalid = _validate(l10n);
    if (invalid != null) {
      error = invalid;
      notifyListeners();
      return false;
    }
    submitting = true;
    error = null;
    notifyListeners();
    try {
      final String? draftGuildId = guildId;
      if (mode == StageTopicMode.start &&
          draftGuildId != null &&
          draftGuildId.isNotEmpty &&
          (isDrafting?.call() ?? false)) {
        await commands.startStageFromDraft(
          draftGuildId,
          channelId,
          topic: topic.text.trim(),
          sendStartNotification: canNotify && notifyEveryone,
        );
      } else if (mode == StageTopicMode.start) {
        await commands.startStage(
          channelId,
          topic: topic.text,
          sendStartNotification: canNotify && notifyEveryone,
        );
      } else {
        await commands.updateTopic(channelId, topic.text);
      }
      onSaved?.call(
        topic.text.trim(),
        mode == StageTopicMode.start && canNotify ? notifyEveryone : null,
      );
      return true;
    } on Object catch (caught) {
      final ApiException api = ApiException.from(caught);
      error = api.code == null
          ? l10n.genericError
          : resolveStageErrorMessage(l10n, api.code);
      return false;
    } finally {
      submitting = false;
      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    topic.dispose();
    super.dispose();
  }
}
