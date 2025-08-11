import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:test_perf/services/api_services.dart';
import 'package:test_perf/services/dio_helper/dio_client.dart';
import 'package:test_perf/services/token_services.dart';
import 'package:test_perf/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:test_perf/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:test_perf/ui/views/home/home_view.dart';
import 'package:test_perf/ui/views/login/login_view.dart';

// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: LoginView),
    MaterialRoute(page: HomeView),

// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: ApiServices),
    LazySingleton(classType: DioClient),
    LazySingleton(classType: TokenService),
    // @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}
