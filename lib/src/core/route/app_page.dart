import 'package:asset/src/core/route/app_route.dart';
import 'package:asset/src/module/detail/view/detail_view.dart';
import 'package:asset/src/module/main_layout/view/main_layout.dart';
import 'package:asset/src/module/dashboard/view/dashboard_view.dart';
import 'package:asset/src/module/movement/view/movement_detail_view.dart';
import 'package:asset/src/module/movement/view/movement_view.dart';
import 'package:asset/src/module/notification/view/notification_view.dart';
import 'package:asset/src/module/scan/view/scan_view.dart';
import 'package:asset/src/module/setting/view/setting_view.dart';
import 'package:asset/src/module/splash/view/splash_view.dart';
import 'package:asset/src/module/transfer/view/transfer_view.dart';
import 'package:asset/src/module/asset_form/view/asset_form_view.dart';
import 'package:get/get.dart';

abstract class AppPages {
  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage(name: AppRoute.splash, page: () => const SplashView()),

    GetPage(name: AppRoute.mainLayout, page: () => const MainLayout()),

    // Default tab screens
    GetPage(name: AppRoute.dashboard, page: () => const DashboardView()),
    GetPage(name: AppRoute.movement, page: () => const MovementView()),
    GetPage(name: AppRoute.scan, page: () => const ScanView()),
    GetPage(name: AppRoute.notification, page: () => const NotificationView()),
    GetPage(name: AppRoute.setting, page: () => const SettingView()),

    // Detail screens from dashboard
    GetPage(name: AppRoute.detail, page: () => DetailView()),
    GetPage(name: AppRoute.add, page: () => const AssetFormView()),
    GetPage(name: AppRoute.transfer, page: () => const TransferView()),
    GetPage(name: AppRoute.update, page: () => const AssetFormView()),

    // Detail screen from movement
    GetPage(name: AppRoute.movementDetail, page: () => MovementDetailView()),
  ];
}
