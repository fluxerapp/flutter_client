import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'instance_maintenance_active_provider.g.dart';

@Riverpod(keepAlive: true)
class InstanceMaintenanceActive extends _$InstanceMaintenanceActive {
  @override
  bool build() {
    ref.watch(fluxerBaseUrlProvider);
    return false;
  }

  void setActive({required bool value}) {
    if (state == value) {
      return;
    }
    state = value;
  }
}
