import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel_state.dart';
import 'package:fluxer_app/features/voice/domain/stage_section.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_panel_provider.g.dart';

String _sectionKey(String channelId, StageSection section) =>
    '$channelId:${section.name}';

@Riverpod(keepAlive: true)
class StagePanels extends _$StagePanels {
  @override
  StagePanelState build() => const StagePanelState();

  void toggle(String channelId, StagePanelKind kind) {
    final StagePanel? open = state.open;
    state = StagePanelState(
      open: open != null && open.channelId == channelId && open.kind == kind
          ? null
          : (channelId: channelId, kind: kind),
      collapsed: state.collapsed,
    );
  }

  void open(String channelId, StagePanelKind kind) {
    state = StagePanelState(
      open: (channelId: channelId, kind: kind),
      collapsed: state.collapsed,
    );
  }

  void close(String channelId) {
    if (state.open?.channelId != channelId) {
      return;
    }
    state = StagePanelState(collapsed: state.collapsed);
  }

  void toggleSection(String channelId, StageSection section) {
    final String key = _sectionKey(channelId, section);
    final Set<String> collapsed = Set<String>.of(state.collapsed);
    if (!collapsed.remove(key)) {
      collapsed.add(key);
    }
    state = StagePanelState(open: state.open, collapsed: collapsed);
  }
}

@riverpod
StagePanelKind? stageOpenPanel(Ref ref, String channelId) => ref.watch(
  stagePanelsProvider.select(
    (StagePanelState s) => s.open?.channelId == channelId ? s.open?.kind : null,
  ),
);

@riverpod
bool stageSectionCollapsed(Ref ref, String channelId, StageSection section) =>
    ref.watch(
      stagePanelsProvider.select(
        (StagePanelState s) =>
            s.collapsed.contains(_sectionKey(channelId, section)),
      ),
    );
