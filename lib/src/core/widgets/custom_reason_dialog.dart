import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:asset/src/core/widgets/custom_button.dart';
import 'package:asset/src/core/widgets/custom_button_outline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomReasonDialog extends StatelessWidget {
  final VoidCallback? onSave;

  const CustomReasonDialog({super.key, this.onSave});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(24.0.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Reason', style: AppTextStyle.bodyMedium),
            SizedBox(height: 16.h),
            TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Value',
                hintStyle: TextStyle(color: Colors.grey[500]),
                contentPadding: EdgeInsets.all(16.r),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: Color(0xFF2962FF),
                    width: 1.5.w,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),

            Row(
              children: [
                Expanded(
                  child: CustomButtonOutline(
                    label: 'Cancel',
                    icon: '',
                    onTap: Get.back,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: CustomButton(
                    label: 'Save',
                    icon: '',
                    onTap: onSave ?? Get.back,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
