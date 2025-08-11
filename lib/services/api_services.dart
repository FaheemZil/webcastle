import 'package:dio/dio.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:test_perf/app/app.locator.dart';
import 'package:test_perf/model/product_model.dart';
import 'package:test_perf/model/response_model.dart';
import 'package:test_perf/services/dio_helper/dio_client.dart';
import 'package:test_perf/services/end_points.dart';

class ApiServices {
  final Dio _dio = locator<DioClient>().client;
  final ExceptionHelper _exceptionHelper = ExceptionHelper();

  Future<String> login() async {
    try {
      final response = await _dio.post(EndPoints.login,
          data: {'device_token': 'test_token', 'device_type': 1});
      if (!_exceptionHelper.isSuccess(response)) {
        throw Exception(response.data['message']);
      }

      final responseModel = LoginResponseModel.fromJson(response.data);
      return responseModel.data['access_token'];
    } catch (e) {
      _exceptionHelper.handleError(e);
      rethrow;
    }
  }

  Future<HomeResponseModel> home() async {
    try {
      final response = await _dio.get(EndPoints.home);
      if (!_exceptionHelper.isSuccess(response)) {
        throw Exception(response.data['message']);
      }

      final responseModel = HomeResponseModel.fromJson(response.data);
      return responseModel;
    } catch (e) {
      _exceptionHelper.handleError(e);
      rethrow;
    }
  }
}

/// helper to handle errors
class ExceptionHelper {
  final DialogService dialogService = locator<DialogService>();
  void handleError(dynamic e) {
    if (e.response?.statusCode == 401) {
      dialogService.showDialog(
        title: 'Error',
        description: 'Unauthorized',
      );
      dialogService.showDialog(
        title: 'Error',
        description: 'Unauthorized',
      );
    } else if (e is DioException) {
      dialogService.showDialog(
        title: 'Error',
        description: e.response?.data['message'] ?? 'Something went wrong',
      );
    } else {
      dialogService.showDialog(
        title: 'Error',
        description: 'Something went wrong',
      );
    }
  }

  bool isSuccess(Response response) {
    if (response.data['error_code'] == 1) {
      dialogService.showDialog(
        title: 'Error',
        description: response.data['message'],
      );
      return false;
    }
    return true;
  }
}
