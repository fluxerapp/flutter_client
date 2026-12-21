import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';

final Provider<(String, String)> imageHostsProvider =
    Provider<(String, String)>((Ref ref) {
      void onChanged() => scheduleMicrotask(() {
        if (ref.mounted) {
          ref.invalidateSelf();
        }
      });
      InstanceEndpoints.imageHosts.addListener(onChanged);
      ref.onDispose(
        () => InstanceEndpoints.imageHosts.removeListener(onChanged),
      );
      return InstanceEndpoints.imageHosts.value;
    });
