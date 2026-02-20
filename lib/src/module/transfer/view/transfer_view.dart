import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:asset/src/core/widgets/custom_button.dart';
import 'package:asset/src/core/widgets/custom_button_outline.dart';
import 'package:asset/src/core/widgets/custom_dropdown.dart';
import 'package:asset/src/module/transfer/controller/transfer_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransferView extends StatelessWidget {
  const TransferView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TransferController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(AppString.transferAsset, style: AppTextStyle.title),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildText(label: AppString.from),
              SizedBox(height: 8.h),
              CustomDropdown(
                value: controller.selectedFrom,
                options: controller.locations,
                onChanged: controller.updateFrom,
              ),
              SizedBox(height: 20.h),
              _buildText(label: AppString.to),
              SizedBox(height: 8.h),
              CustomDropdown(
                value: controller.selectedTo,
                options: controller.locations,
                onChanged: controller.updateTo,
              ),
              Divider(height: 50.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButtonOutline(
                      label: AppString.cancel,
                      icon: '',
                      onTap: Get.back,
                    ),
                  ),
                  SizedBox(width: 11.w),
                  Expanded(
                    child: CustomButton(
                      label: AppString.save,
                      icon: 'assets/icons/save.png',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildText({required String label}) {
    return Text(label, style: AppTextStyle.bodyMedium);
  }
}
