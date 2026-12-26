import 'package:dio/dio.dart';
import 'package:fluxer_app/core/api/transient_network_error.dart';

class LinkFailureInterceptor extends Interceptor {
  LinkFailureInterceptor({required this._onLinkFailure});

  final void Function() _onLinkFailure;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (isNetworkFailure(err)) {
      _onLinkFailure();
    }
    handler.next(err);
  }
}
