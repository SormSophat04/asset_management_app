import 'package:asset/src/core/constant/app_color.dart';
import 'package:asset/src/core/constant/app_status.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:asset/src/module/movement/controller/movement_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCardMovement extends StatelessWidget {
  const CustomCardMovement({
    super.key,
    required this.controller,
    required this.index,
  });

  final MovementController controller;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColor.grey.withValues(alpha: 0.3),
          width: 1.w,
        ),
      ),
      child: Column(
        children: [
          _buildHead(),
          Divider(height: 40.h, color: Colors.grey.shade300),
          _buildBody(),
        ],
      ),
    );
  }

  Widget _buildHead() {
    return Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: 48.h,
            width: 48.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: controller.selectedTab.color.withAlpha(20),
            ),
            child: Padding(
              padding: EdgeInsets.all(8.0.r),
              child: Image.asset(
                'assets/images/image.png',
                color: controller.selectedTab.color,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${controller.movements[index].asset?.nameEn}',
                  style: AppTextStyle.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${controller.movements[index].asset?.category?.name}',
                  style: AppTextStyle.bodyCardGrey,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: controller.selectedTab.color.withAlpha(20),
            ),
            child: Center(
              child: Text(
                controller.selectedTab.label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: controller.selectedTab.color,
                  fontFamily: 'Arimo',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/icons/detail (4).png',
                color: AppColor.primary,
                width: 20.w,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppString.from, style: AppTextStyle.bodySmall),
                    Text(
                      controller.movements[index].fromLocation?.name ?? '-',
                      style: AppTextStyle.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/icons/detail (4).png',
                color: Colors.green,
                width: 20.w,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppString.to, style: AppTextStyle.bodySmall),
                    Text(
                      controller.movements[index].toLocation?.name ?? '-',
                      style: AppTextStyle.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Wrap(
            spacing: 10.w,
            runSpacing: 4.h,
            children: [
              Text(
                controller.movements[index].requestedByUser?.fullName ?? '-',
                style: AppTextStyle.bodyCardGrey,
              ),
              if (controller.selectedTab == MovementStatus.rejected ||
                  controller.selectedTab == MovementStatus.completed)
                Text(
                  'By ${controller.movements[index].reviewedByUser?.fullName ?? '-'}',
                  style: AppTextStyle.bodyCardGrey,
                ),
            ],
          ),
          SizedBox(height: 10.h),
          if (controller.selectedTab == MovementStatus.rejected)
            _buildMsg(
              icon: 'assets/icons/cancel.png',
              label: 'Rejected by Emma Wilson',
            ),
          if (controller.selectedTab == MovementStatus.completed)
            _buildMsg(
              icon: 'assets/icons/check.png',
              label: 'Approved by Emma Wilson',
            ),
        ],
      ),
    );
  }

  Widget _buildMsg({required String icon, required String label}) {
    return Row(
      children: [
        Image.asset(icon, width: 15.w, color: controller.selectedTab.color),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: controller.selectedTab.color,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              fontFamily: 'Arimo',
            ),
          ),
        ),
      ],
    );
  }
}
