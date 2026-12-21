import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/endpoint_normalizer.dart';

String instanceKeyOf(InstanceConfigSnapshot snapshot) =>
    const InstanceEndpointNormalizer()
        .formatDisplayDomain(snapshot.displayDomain)
        .toLowerCase();

String? accountInstanceKey(String? snapshotJson) {
  if (snapshotJson == null || snapshotJson.isEmpty) {
    return instanceKeyOf(InstanceConfigSnapshot.officialDefault());
  }
  try {
    return instanceKeyOf(InstanceConfigSnapshot.fromJson(snapshotJson));
  } on Object {
    return null;
  }
}
