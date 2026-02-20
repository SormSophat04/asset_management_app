import 'package:asset/src/core/constant/app_color.dart';
import 'package:asset/src/core/constant/app_status.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:asset/src/core/widgets/custom_app_bar.dart';
import 'package:asset/src/core/widgets/custom_button.dart';
import 'package:asset/src/core/widgets/custom_button_outline.dart';
import 'package:asset/src/module/movement/controller/movement_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MovementDetailView extends StatelessWidget {
  const MovementDetailView({super.key});

  MovementStatus get movementStatus {
    final dynamic args = Get.arguments;
    return args is MovementStatus ? args : MovementStatus.pending;
  }

  bool get _showActionButtons => movementStatus == MovementStatus.pending;

  @override
  Widget build(BuildContext context) {
    final MovementController controller = Get.find<MovementController>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(90.h),
        child: CustomAppBar(
          title: AppString.computer,
          status: movementStatus.label,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
        child: Column(
          children: [
            _buildAssetImage(),
            SizedBox(height: 16.h),
            _buildBody(),
            SizedBox(height: 16.h),
            if (movementStatus == MovementStatus.rejected) _buildReason(),
          ],
        ),
      ),
      bottomNavigationBar: _showActionButtons
          ? SafeArea(
              minimum: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
              child: Row(
                children: [
                  Expanded(
                    child: CustomButtonOutline(
                      label: 'Reject',
                      icon: '',
                      onTap: controller.reasonDialog,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  const Expanded(
                    child: CustomButton(label: 'Approve', icon: ''),
                  ),
                ],
              ),
            )
          : null,
    );
  }

  Widget _buildReason() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: Colors.grey.shade200, width: 1.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                'assets/icons/detail (1).png',
                color: AppColor.primary,
                width: 20.w,
              ),
              SizedBox(width: 10.w),
              Text(AppString.reason, style: AppTextStyle.bodyMedium),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
            style: AppTextStyle.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildAssetImage() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: AppColor.black.withValues(alpha: 0.2),
          width: 1.w,
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 192.h,
            width: double.infinity,
            margin: EdgeInsets.all(24.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: AppColor.primary.withValues(alpha: 0.1),
            ),
            child: Image.asset('assets/images/image.png'),
          ),
          Text(AppString.computer, style: AppTextStyle.bodyMedium),
          SizedBox(height: 4.h),
          Text('OptiPlex 7090', style: AppTextStyle.bodySmall),
          SizedBox(height: 4.h),
          Text(
            'Phnom Penh, Cambodia',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTextStyle.bodySmall,
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: Colors.grey.shade200, width: 1.w),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLocationBlock(
            iconColor: AppColor.primary,
            label: AppString.from,
            value: 'Building A, 3rd Floor, Phnom Penh',
          ),
          SizedBox(height: 10.h),
          _buildLocationBlock(
            iconColor: Colors.green,
            label: AppString.to,
            value: 'Building A, 3rd Floor, Phnom Penh',
          ),
          SizedBox(height: 10.h),
          Wrap(
            spacing: 10.w,
            runSpacing: 4.h,
            children: [
              Text('By Ronaldo', style: AppTextStyle.bodyCardGrey),
              if (movementStatus == MovementStatus.rejected ||
                  movementStatus == MovementStatus.completed)
                Text('By Ronaldo', style: AppTextStyle.bodyCardGrey),
            ],
          ),
          SizedBox(height: 10.h),
          if (movementStatus == MovementStatus.rejected)
            _buildMsg(
              icon: 'assets/icons/cancel.png',
              label: 'Rejected by Emma Wilson',
            ),
          if (movementStatus == MovementStatus.completed)
            _buildMsg(
              icon: 'assets/icons/check.png',
              label: 'Approved by Emma Wilson',
            ),
        ],
      ),
    );
  }

  Widget _buildLocationBlock({
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          'assets/icons/detail (4).png',
          color: iconColor,
          width: 20.w,
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyle.bodySmall),
              Text(value, style: AppTextStyle.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMsg({required String icon, required String label}) {
    return Row(
      children: [
        Image.asset(icon, width: 15.w, color: movementStatus.color),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: movementStatus.color,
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
