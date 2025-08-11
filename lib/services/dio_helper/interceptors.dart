import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:test_perf/app/app.locator.dart';
import 'package:test_perf/services/token_services.dart';

class AppInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = locator<TokenService>().token;
    log('token: $token');
    options.headers['Authorization'] = 'Bearer $token';

    super.onRequest(options, handler);
  }

  // @override
  // void onError(DioException err, ErrorInterceptorHandler handler) {
  //   String errorMessage = '';
  //   try {
  //     errorMessage = err.response?.data['message'];
  //   } catch (_) {
  //     errorMessage = err.response?.statusMessage ?? 'Something went wrong!';
  //   }

  //   locator<DialogService>().showDialog(
  //     title: 'Error',
  //     description: errorMessage,
  //   );

  //   handler.next(err);
  // }
}
