import 'package:stacked/stacked.dart';
import 'package:test_perf/app/app.locator.dart';
import 'package:test_perf/services/api_services.dart';
import 'package:test_perf/services/token_services.dart';

class LoginViewModel extends BaseViewModel {
  final ApiServices _apiServices = locator<ApiServices>();
  bool isLoading = false;
  String? token;

  Future<void> login() async {
    try {
      isLoading = true;
      rebuildUi();
      final response = await _apiServices.login();
      locator<TokenService>().setToken(response);
    } finally {
      isLoading = false;
      rebuildUi();
    }
  }
}
