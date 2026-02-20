import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:asset/src/core/model/asset_model.dart';
import 'package:asset/src/core/route/app_route.dart';
import 'package:asset/src/core/widgets/custom_button.dart';
import 'package:asset/src/core/widgets/custom_button_outline.dart';
import 'package:asset/src/core/widgets/custom_dropdown.dart';
import 'package:asset/src/core/widgets/custom_field_date.dart';
import 'package:asset/src/core/widgets/custom_text_field.dart';
import 'package:asset/src/module/asset_form/controller/asset_form_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

enum AssetFormMode { add, update }

class AssetFormView extends StatefulWidget {
  const AssetFormView({super.key});

  @override
  State<AssetFormView> createState() => _AssetFormViewState();
}

class _AssetFormViewState extends State<AssetFormView> {
  late final _AssetFormConfig _formConfig;

  @override
  void initState() {
    super.initState();
    _formConfig = _AssetFormConfig.fromArguments(
      arguments: Get.arguments,
      currentRoute: Get.currentRoute,
    );
    Get.find<AssetFormController>().initialize(asset: _formConfig.asset);
  }

  @override
  Widget build(BuildContext context) {
    final bool isUpdateMode = _formConfig.mode == AssetFormMode.update;

    return GetBuilder<AssetFormController>(
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            isUpdateMode ? AppString.updateAsset : AppString.addAsset,
          ),
          elevation: 0,
        ),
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
                        CustomTextField(
                          controller: controller.assetNameEnglishController,
                        ),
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
                        CustomTextField(
                          controller: controller.assetNameKhmerController,
                        ),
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
                        CustomTextField(controller: controller.modelController),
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
                        CustomTextField(
                          controller: controller.referenceController,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.serialNumber),
              SizedBox(height: 16.h),
              CustomTextField(controller: controller.serialNumberController),
              SizedBox(height: 16.h),
              _buildText(label: AppString.categoryLabel),
              SizedBox(height: 8.h),
              if (controller.isLoadingCategories) ...[
                SizedBox(
                  height: 20.h,
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
              ],
              CustomDropdown(
                value: controller.selectedCategory,
                options: controller.categoryOptions,
                onChanged: controller.updateCategory,
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.departmentLabel),
              SizedBox(height: 8.h),
              CustomDropdown(
                value: controller.selectedDepartment,
                options: controller.departmentOptions,
                onChanged: controller.updateDepartment,
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.secondHandLabel),
              SizedBox(height: 8.h),
              CustomDropdown(
                value: controller.selectedSecondHand,
                options: controller.secondHandOptions,
                onChanged: controller.updateSecondHand,
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.assetDetails),
              SizedBox(height: 8.h),
              CustomTextField(
                isDescription: true,
                controller: controller.assetDetailController,
              ),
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
                        CustomTextField(
                          controller: controller.quantityController,
                        ),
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
                        CustomTextField(
                          controller: controller.unitAmountUsdController,
                        ),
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
                        CustomTextField(
                          controller: controller.totalPriceKhrController,
                        ),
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
                        CustomTextField(
                          controller: controller.totalPriceUsdController,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildText(label: AppString.fundSource),
              SizedBox(height: 8.h),
              CustomTextField(controller: controller.fundSourceController),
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
                        CustomTextField(
                          controller: controller.depreciationRateController,
                        ),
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
                        CustomTextField(
                          controller: controller.usefulLifeYearsController,
                        ),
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
                        CustomTextField(
                          controller: controller.warrantyMonthsController,
                        ),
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
              CustomTextField(controller: controller.salvageValueUsdController),
              SizedBox(height: 16.h),
              _buildTitleText(label: AppString.vendorApproval),
              SizedBox(height: 16.h),
              _buildText(label: AppString.vendor),
              SizedBox(height: 8.h),
              CustomTextField(controller: controller.vendorController),
              SizedBox(height: 16.h),
              _buildText(label: AppString.approvedBy),
              SizedBox(height: 8.h),
              CustomTextField(controller: controller.approvedByController),
              SizedBox(height: 16.h),
              _buildText(label: AppString.approvalNote),
              SizedBox(height: 8.h),
              CustomTextField(
                isDescription: true,
                controller: controller.approvalNoteController,
              ),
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
                      label: isUpdateMode ? AppString.update : AppString.add,
                      icon: 'assets/icons/save.png',
                      onTap: () {
                        if (isUpdateMode) {
                          controller.updateAsset();
                        } else {
                          controller.createAsset();
                        }
                      },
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

class _AssetFormConfig {
  const _AssetFormConfig({required this.mode, this.asset});

  final AssetFormMode mode;
  final AssetModel? asset;

  factory _AssetFormConfig.fromArguments({
    required dynamic arguments,
    required String currentRoute,
  }) {
    AssetModel? currentAsset;

    if (arguments is AssetModel) {
      currentAsset = arguments;
    } else if (arguments is Map) {
      final dynamic asset = arguments['asset'];
      if (asset is AssetModel) {
        currentAsset = asset;
      }
    }

    final AssetFormMode mode =
        currentAsset != null || currentRoute == AppRoute.update
        ? AssetFormMode.update
        : AssetFormMode.add;

    return _AssetFormConfig(mode: mode, asset: currentAsset);
  }
}
