import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/stage_counts.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';

@immutable
class StageChannelsState {
  const StageChannelsState({
    this.supported = false,
    this.instances = const <String, StageInstance>{},
    this.counts = const <String, StageCounts>{},
    this.ended = const <String>{},
    this.maxVideoUsers = const <String, int>{},
  });

  final bool supported;
  final Map<String, StageInstance> instances;
  final Map<String, StageCounts> counts;
  final Set<String> ended;
  final Map<String, int> maxVideoUsers;

  StageChannelsState copyWith({
    bool? supported,
    Map<String, StageInstance>? instances,
    Map<String, StageCounts>? counts,
    Set<String>? ended,
    Map<String, int>? maxVideoUsers,
  }) {
    return StageChannelsState(
      supported: supported ?? this.supported,
      instances: instances ?? this.instances,
      counts: counts ?? this.counts,
      ended: ended ?? this.ended,
      maxVideoUsers: maxVideoUsers ?? this.maxVideoUsers,
    );
  }
}
