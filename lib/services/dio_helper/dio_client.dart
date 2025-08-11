import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:test_perf/services/dio_helper/interceptors.dart';

class DioClient {
  Dio get client {
    final Dio dio = Dio(
      BaseOptions(
          baseUrl: 'https://s419.previewbay.com/fragrance-b2b-backend/api/v1'),
    );

    dio.interceptors.add(AppInterceptor());
    dio.interceptors.add(
      LogInterceptor(
        logPrint: (object) {
          log(object.toString(), name: '[dio]');
        },
      ),
    );

    return dio;
  }
}
