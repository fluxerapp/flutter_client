import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_geo_provider.dart';
import 'package:fluxer_dart/export.dart';

GeolocationResponse _response({
  String? countryCode,
  String? regionCode,
  List<GeoEntry> blur = const <GeoEntry>[],
  List<GeoEntry> restricted = const <GeoEntry>[],
  List<GeoEntry> blocked = const <GeoEntry>[],
}) {
  return GeolocationResponse(
    countryCode: countryCode,
    regionCode: regionCode,
    latitude: null,
    longitude: null,
    ageRestrictedGeos: restricted,
    ageBlockedGeos: blocked,
    ageBlurGeos: blur,
  );
}

class _GeolocationApi implements GeolocationApi {
  _GeolocationApi(this.answers);

  final List<Object> answers;
  int calls = 0;

  @override
  Future<GeolocationResponse> getClientGeolocation() async {
    final Object answer = answers[calls++];
    if (answer is GeolocationResponse) {
      return answer;
    }
    return await Future<GeolocationResponse>.error(answer);
  }
}

class _Client extends FluxerClient {
  _Client(this.api) : super(Dio());

  final _GeolocationApi api;

  @override
  GeolocationApi get geolocation => api;
}

DioException _failure({int? status}) {
  final RequestOptions options = RequestOptions(path: '/');
  return DioException(
    requestOptions: options,
    response: status == null
        ? null
        : Response<Object?>(requestOptions: options, statusCode: status),
  );
}

void main() {
  const List<GeoEntry> blur = <GeoEntry>[
    GeoEntry(countryCode: 'GB', regionCode: null),
    GeoEntry(countryCode: 'US', regionCode: 'TX'),
  ];

  test('a listed country blurs', () {
    expect(
      isInMatureBlurRegion(_response(countryCode: 'GB', blur: blur)),
      isTrue,
    );
    expect(
      isInMatureBlurRegion(_response(countryCode: 'DE', blur: blur)),
      isFalse,
    );
  });

  test('a region-scoped entry needs a matching region', () {
    expect(
      isInMatureBlurRegion(
        _response(countryCode: 'US', regionCode: 'CA', blur: blur),
      ),
      isFalse,
    );
    expect(
      isInMatureBlurRegion(
        _response(countryCode: 'US', regionCode: 'TX', blur: blur),
      ),
      isTrue,
    );
  });

  test('an unknown country does not blur', () {
    expect(isInMatureBlurRegion(_response(blur: blur)), isFalse);
  });

  test('the retired gate lists are ignored', () {
    const List<GeoEntry> gb = <GeoEntry>[
      GeoEntry(countryCode: 'GB', regionCode: null),
    ];
    expect(
      isInMatureBlurRegion(
        _response(countryCode: 'GB', restricted: gb, blocked: gb),
      ),
      isFalse,
    );
  });

  testWidgets('a lookup without an answer is tried again', (tester) async {
    final _GeolocationApi api = _GeolocationApi(<Object>[
      _failure(),
      _response(countryCode: 'GB', blur: blur),
    ]);
    final ProviderContainer container = ProviderContainer(
      overrides: [fluxerClientProvider.overrideWithValue(_Client(api))],
    );
    addTearDown(container.dispose);
    container.listen(inMatureBlurRegionProvider, (_, _) {});
    await tester.pump();
    expect(container.read(inMatureBlurRegionProvider).value, isFalse);

    await tester.pump(const Duration(minutes: 1));
    await tester.pump();
    expect(api.calls, 2);
    expect(container.read(inMatureBlurRegionProvider).value, isTrue);
  });

  testWidgets('an instance without the lookup is asked once', (tester) async {
    final _GeolocationApi api = _GeolocationApi(<Object>[
      _failure(status: 404),
    ]);
    final ProviderContainer container = ProviderContainer(
      overrides: [fluxerClientProvider.overrideWithValue(_Client(api))],
    );
    addTearDown(container.dispose);
    container.listen(inMatureBlurRegionProvider, (_, _) {});
    await tester.pump();
    await tester.pump(const Duration(minutes: 5));
    expect(api.calls, 1);
    expect(container.read(inMatureBlurRegionProvider).value, isFalse);
  });
}
