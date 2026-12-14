import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mature_geo_provider.g.dart';

const Duration _kLookupTimeout = Duration(seconds: 5);
const Duration _kLookupRetryDelay = Duration(minutes: 1);

bool isInMatureBlurRegion(GeolocationResponse response) {
  final String? country = response.countryCode;
  if (country == null) {
    return false;
  }
  return response.ageBlurGeos.any(
    (GeoEntry entry) =>
        entry.countryCode == country &&
        (entry.regionCode == null || entry.regionCode == response.regionCode),
  );
}

@Riverpod(keepAlive: true)
Future<bool> inMatureBlurRegion(Ref ref) async {
  ref.watch(activeInstanceProvider);
  try {
    final GeolocationResponse response = await ref
        .read(fluxerClientProvider)
        .geolocation
        .getClientGeolocation()
        .timeout(_kLookupTimeout);
    return isInMatureBlurRegion(response);
  } on Object catch (error, stackTrace) {
    talker.warning('Failed to resolve the client location', error, stackTrace);
    final int? status = error is DioException
        ? error.response?.statusCode
        : null;
    final bool isTemporary = status == null || status >= 500;
    if (isTemporary && ref.mounted) {
      final Timer retry = Timer(_kLookupRetryDelay, ref.invalidateSelf);
      ref.onDispose(retry.cancel);
    }
    return false;
  }
}
