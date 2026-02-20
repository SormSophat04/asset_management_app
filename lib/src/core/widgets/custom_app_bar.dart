import 'package:asset/src/core/constant/app_color.dart';
import 'package:asset/src/core/constant/app_status.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final String? status;

  const CustomAppBar({super.key, required this.title, this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90.h,
      padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 30.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 1.w),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Icon(Icons.arrow_back, color: Colors.black, size: 24.sp),
          ),
          SizedBox(width: 16.w),
          Text(
            title,
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.w500,
              fontFamily: 'Arimo',
            ),
          ),
          const Spacer(),
          if (status != null && status!.isNotEmpty)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: _statusColor(status!).withAlpha(20),
              ),
              child: Text(
                status!,
                style: TextStyle(
                  color: _statusColor(status!),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Arimo',
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _statusColor(String statusName) {
    return MovementStatusX.fromLabel(statusName)?.color ?? AppColor.grey;
  }
}
