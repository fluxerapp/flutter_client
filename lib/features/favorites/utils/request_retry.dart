import 'package:dio/dio.dart';

bool isRetryableRequestError(Object error) {
  if (error is! DioException) {
    return false;
  }
  final int? status = error.response?.statusCode;
  if (status == null) {
    return error.type != DioExceptionType.cancel &&
        error.type != DioExceptionType.badCertificate;
  }
  return status == 429 || status >= 500;
}

Duration retryBackoff(Duration base, int attempt) =>
    base * (1 << (attempt < 5 ? attempt : 5));
