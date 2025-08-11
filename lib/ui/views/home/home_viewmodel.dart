import 'package:stacked/stacked.dart';
import 'package:test_perf/app/app.locator.dart';
import 'package:test_perf/model/product_model.dart';
import 'package:test_perf/services/api_services.dart';

class HomeViewModel extends BaseViewModel {
  final ApiServices _apiServices = locator<ApiServices>();
  HomeResponseModel? homeResponseModel;
  bool isLoading = false;
  Future<void> getHome() async {
    try {
      isLoading = true;
      rebuildUi();
      homeResponseModel = await _apiServices.home();
    } finally {
      isLoading = false;
      rebuildUi();
    }
  }

  // @override
  // void setOnModelReadyCalled(bool value) {
  //   // TODO: implement setOnModelReadyCalled
  //   super.setOnModelReadyCalled(value);

  //   getHome();
  // }
}
