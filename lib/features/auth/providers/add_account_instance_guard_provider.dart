import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_selector_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_account_instance_guard_provider.g.dart';

@Riverpod(keepAlive: true)
class AddAccountInstanceGuard extends _$AddAccountInstanceGuard {
  @override
  InstanceConfigSnapshot? build() => null;

  void arm(InstanceConfigSnapshot snapshot) {
    if (state == snapshot) {
      return;
    }
    state = snapshot;
  }

  void disarm() {
    state = null;
  }

  void release() {
    if (state == null) {
      return;
    }
    restoreActiveInstance();
    disarm();
    ref.invalidate(instanceSelectorProvider);
  }

  void restoreActiveInstance() {
    final InstanceConfigSnapshot? snapshot = state;
    if (snapshot != null) {
      ref.read(activeInstanceProvider.notifier).applySnapshot(snapshot);
    }
  }
}
