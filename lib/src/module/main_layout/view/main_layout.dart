import 'package:asset/src/core/constant/app_color.dart';
import 'package:asset/src/core/constant/app_size.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/module/dashboard/view/dashboard_view.dart';
import 'package:asset/src/module/main_layout/controller/main_layout_controller.dart';
import 'package:asset/src/module/movement/view/movement_view.dart';
import 'package:asset/src/module/notification/view/notification_view.dart';
import 'package:asset/src/module/scan/view/scan_view.dart';
import 'package:asset/src/module/setting/view/setting_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  static final List<Widget> _screens = <Widget>[
    const DashboardView(),
    const MovementView(),
    const ScanView(),
    const NotificationView(),
    const SettingView(),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainLayoutController>(
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        body: _screens[controller.selectedIndex],
        extendBody: true,
        bottomNavigationBar: Container(
          height: AppSize.h64,
          padding: EdgeInsets.only(top: 12.h),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: Colors.black54, width: 1.w),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildItem(
                icon: 'assets/icons/Icon.png',
                label: AppString.dashboard,
                index: 0,
                controller: controller,
              ),
              _buildItem(
                icon: 'assets/icons/Icon-1.png',
                label: AppString.movement,
                index: 1,
                controller: controller,
              ),
              _buildItem(
                icon: 'assets/icons/Icon-2.png',
                label: AppString.scan,
                index: 2,
                controller: controller,
              ),
              _buildItem(
                icon: 'assets/icons/Icon-3.png',
                label: AppString.notification,
                index: 3,
                controller: controller,
              ),
              _buildItem(
                icon: 'assets/icons/Icon-4.png',
                label: AppString.setting,
                index: 4,
                controller: controller,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItem({
    required String icon,
    required String label,
    required int index,
    required MainLayoutController controller,
  }) {
    final bool isActive = controller.selectedIndex == index;

    return GestureDetector(
      onTap: () => controller.selectIndex(index),
      child: Column(
        children: [
          Image.asset(
            icon,
            width: 24.w,
            height: 24.w,
            alignment: Alignment.center,
            color: isActive ? AppColor.primary : AppColor.grey,
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              fontFamily: 'Arimo',
              color: isActive ? AppColor.primary : AppColor.grey,
            ),
          ),
        ],
      ),
    );
  }
}
