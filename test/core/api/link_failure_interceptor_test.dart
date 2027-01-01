import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/link_failure_interceptor.dart';
import 'package:fluxer_app/core/api/transient_network_error.dart';

class _Adapter implements HttpClientAdapter {
  _Adapter(this.respond);

  final ResponseBody Function(RequestOptions options) respond;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => respond(options);

  @override
  void close({bool force = false}) {}
}

void main() {
  Future<int> failuresFor(
    ResponseBody Function(RequestOptions options) respond,
  ) async {
    var failures = 0;
    final Dio dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = _Adapter(respond)
      ..interceptors.add(
        LinkFailureInterceptor(onLinkFailure: () => failures++),
      );
    await expectLater(dio.get<void>('/x'), throwsA(isA<DioException>()));
    return failures;
  }

  test('reports only requests that never got an answer', () async {
    expect(
      await failuresFor(
        (RequestOptions options) => throw const SocketException('unreachable'),
      ),
      1,
    );
    expect(
      await failuresFor(
        (RequestOptions options) =>
            throw const HttpException('Connection reset by peer'),
      ),
      1,
    );
    expect(await failuresFor((_) => ResponseBody.fromString('', 500)), 0);
    expect(await failuresFor((_) => ResponseBody.fromString('', 429)), 0);
  });

  test('tells a request that may have landed from one that never left', () {
    final RequestOptions options = RequestOptions(path: '/x');
    DioException error(DioExceptionType type, [Object? inner]) =>
        DioException(requestOptions: options, type: type, error: inner);

    expect(
      requestMayHaveLanded(error(DioExceptionType.receiveTimeout)),
      isTrue,
    );
    expect(
      requestMayHaveLanded(
        error(
          DioExceptionType.unknown,
          const HttpException('Connection reset by peer'),
        ),
      ),
      isTrue,
    );
    expect(
      requestMayHaveLanded(error(DioExceptionType.connectionTimeout)),
      isFalse,
    );
    expect(
      requestMayHaveLanded(
        error(
          DioExceptionType.connectionError,
          const SocketException('unreachable'),
        ),
      ),
      isFalse,
    );
    expect(requestMayHaveLanded(error(DioExceptionType.cancel)), isFalse);
  });
}
