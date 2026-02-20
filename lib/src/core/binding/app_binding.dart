import 'package:asset/src/module/asset_form/controller/asset_form_controller.dart';
import 'package:asset/src/module/dashboard/controller/dashboard_controller.dart';
import 'package:asset/src/module/main_layout/controller/main_layout_controller.dart';
import 'package:asset/src/module/movement/controller/movement_controller.dart';
import 'package:asset/src/module/setting/controller/setting_controller.dart';
import 'package:asset/src/module/splash/controller/splash_controller.dart';
import 'package:asset/src/module/transfer/controller/transfer_controller.dart';
import 'package:get/get.dart';

class AppBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController(), fenix: true);
    Get.lazyPut<MainLayoutController>(
      () => MainLayoutController(),
      fenix: true,
    );
    Get.lazyPut<DashboardController>(() => DashboardController(), fenix: true);
    Get.lazyPut<MovementController>(() => MovementController(), fenix: true);
    Get.lazyPut<TransferController>(() => TransferController(), fenix: true);
    Get.lazyPut<AssetFormController>(() => AssetFormController(), fenix: true);
    Get.lazyPut<SettingController>(() => SettingController(), fenix: true);
  }
}
