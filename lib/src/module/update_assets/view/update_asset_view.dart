import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:asset/src/core/widgets/custom_button.dart';
import 'package:asset/src/core/widgets/custom_button_outline.dart';
import 'package:asset/src/core/widgets/custom_dropdown.dart';
import 'package:asset/src/core/widgets/custom_field_date.dart';
import 'package:asset/src/core/widgets/custom_text_field.dart';
import 'package:asset/src/module/update_assets/controller/update_asset_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpdateAssetView extends StatelessWidget {
  const UpdateAssetView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UpdateAssetController>(
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text(AppString.updateAsset), elevation: 0),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitleText(label: AppString.basicInformation),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.assetNameEnglish),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.assetNameKhmer),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.modelLabel),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.referenceLabel),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.serialNumber),
              SizedBox(height: 16.h),
              CustomTextField(),
              SizedBox(height: 16.h),
              _buildText(label: AppString.categoryLabel),
              SizedBox(height: 8.h),
              CustomDropdown(
                value: controller.selectedCategory,
                options: controller.options,
                onChanged: controller.updateCategory,
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.departmentLabel),
              SizedBox(height: 8.h),
              CustomDropdown(
                value: controller.selectedDepartment,
                options: controller.options,
                onChanged: controller.updateDepartment,
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.secondHandLabel),
              SizedBox(height: 8.h),
              CustomDropdown(
                value: controller.selectedSecondHand,
                options: controller.options,
                onChanged: controller.updateSecondHand,
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.assetDetails),
              SizedBox(height: 8.h),
              CustomTextField(isDescription: true),
              SizedBox(height: 16.h),
              _buildTitleText(label: AppString.financialInformation),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.quantity),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.unitAmountUsd),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.totalPriceKhr),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.totalPriceUsd),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.fundSource),
              SizedBox(height: 8.h),
              CustomTextField(),
              SizedBox(height: 16.h),
              _buildTitleText(label: AppString.depreciationWarration),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.depreciationRatePercent),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.usefulLifeYears),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.purchaseDate),
              SizedBox(height: 8.h),
              CustomFieldDate(
                labelText: '',
                controller: controller.purchaseDateController,
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.warrantyMonths),
                        SizedBox(height: 8.h),
                        CustomTextField(),
                      ],
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildText(label: AppString.depreciationDate),
                        SizedBox(height: 8.h),
                        CustomFieldDate(
                          labelText: '',
                          controller: controller.depreciationDateController,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.salvageValueUsd),
              SizedBox(height: 8.h),
              CustomTextField(),
              SizedBox(height: 16.h),
              _buildTitleText(label: AppString.vendorApproval),
              SizedBox(height: 16.h),
              _buildText(label: AppString.vendor),
              SizedBox(height: 8.h),
              CustomTextField(),
              SizedBox(height: 16.h),
              _buildText(label: AppString.approvedBy),
              SizedBox(height: 8.h),
              CustomTextField(),
              SizedBox(height: 16.h),
              _buildText(label: AppString.approvalNote),
              SizedBox(height: 8.h),
              CustomTextField(isDescription: true),
              SizedBox(height: 16.h),
              _buildText(label: AppString.image),
              SizedBox(height: 8.h),
              _buildImage(),
              Divider(height: 40.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButtonOutline(
                      label: AppString.cancel,
                      icon: '',
                      onTap: Get.back,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: CustomButton(
                      label: AppString.save,
                      icon: 'assets/icons/save.png',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Container(
      height: 159.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Image.asset('assets/images/image.png'),
    );
  }

  Widget _buildTitleText({required String label}) {
    return Text(label, style: AppTextStyle.bodyMedium);
  }

  Widget _buildText({required String label}) {
    return Text(label, style: AppTextStyle.bodyMediumBlack);
  }
}
