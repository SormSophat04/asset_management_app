import 'package:asset/src/core/constant/app_color.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/module/setting/controller/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingView extends StatelessWidget {
  const SettingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.h),
        child: _buildHeader(),
      ),
      body: SingleChildScrollView(
        child: Column(children: [_buildNotification(), _buildLogout()]),
      ),
    );
  }

  Widget _buildLogout() {
    return Container(
      height: 82.h,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade300, width: 1.w),
      ),
      child: Row(
        children: [
          Container(
            height: 48.h,
            width: 48.w,
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: Color(0xffEA1A24),
            ),
            child: Image.asset('assets/icons/Logout.png'),
          ),
          SizedBox(width: 16.w),
          Text(
            'Logout',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotification() {
    return GetBuilder<SettingController>(
      builder: (controller) => Container(
        height: 82.h,
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colors.grey.shade300, width: 1.w),
        ),
        child: Row(
          children: [
            Container(
              height: 48.h,
              width: 48.w,
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColor.primary.withAlpha(40),
              ),
              child: Image.asset(
                'assets/icons/Icon-3.png',
                color: AppColor.primary,
              ),
            ),
            SizedBox(width: 16.w),
            Text(
              AppString.notification,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            const Spacer(),
            Container(
              height: 48.h,
              width: 48.w,
              padding: EdgeInsets.all(12.r),
              child: Switch(
                value: controller.isNotificationEnabled,
                onChanged: controller.toggleNotification,
                inactiveThumbColor: Colors.grey,
                inactiveTrackColor: Colors.grey.shade300,
                activeTrackColor: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(top: 40.h, left: 16.w, right: 16.w),
      child: Text(
        AppString.setting,
        style: TextStyle(
          fontSize: 25.sp,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
    );
  }
}
