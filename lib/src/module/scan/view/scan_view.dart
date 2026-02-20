import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScanView extends StatelessWidget {
  const ScanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: _buildBody()));
  }

  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Scan QR Code',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20.h),
        Container(
          height: 224.h,
          width: 224.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: Colors.grey, width: 4.w),
          ),
        ),
        SizedBox(height: 20.h),
        Text('Camera Access Required', style: AppTextStyle.bodyMedium),
        SizedBox(height: 10.h),
        Text(
          'Position QR code within frame',
          style: AppTextStyle.bodyCardGrey,
        ),
      ],
    );
  }
}
