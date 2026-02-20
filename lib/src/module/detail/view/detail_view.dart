import 'package:asset/src/core/constant/app_color.dart';
import 'package:asset/src/core/constant/app_status.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:asset/src/core/route/app_route.dart';
import 'package:asset/src/core/widgets/custom_button.dart';
import 'package:asset/src/core/widgets/custom_button_outline.dart';
import 'package:asset/src/module/detail/widgets/custom_card_asset_detail.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailView extends StatelessWidget {
  final assets = Get.arguments;
  DetailView({super.key});

  AssetStatus get assetStatus {
    return assets is AssetStatus ? assets : AssetStatus.pending;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(AppString.computer, style: AppTextStyle.title),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAssetImage(),
              SizedBox(height: 16.h),
              CustomCardAssetDetail(
                title: AppString.basicInformation,
                icon: 'assets/icons/detail (1).png',
                status: assetStatus,
                rows: [
                  DetailRowData(
                    name: AppString.assetsId,
                    value: '${assets.id}',
                  ),
                  DetailRowData(
                    name: AppString.category,
                    value: '${assets.category?.name ?? ''}',
                  ),
                  DetailRowData(
                    name: AppString.reference,
                    value: '${assets.reference ?? ''}',
                  ),
                  DetailRowData(
                    name: AppString.serialNumber,
                    value: '${assets.serialNumber ?? ''}',
                  ),
                  DetailRowData(
                    name: AppString.department,
                    value: '${assets.department?.name ?? ''}',
                  ),
                  DetailRowData(
                    name: AppString.secondHand,
                    value: assets.isSecondHand ? 'Yes' : 'No',
                  ),
                  DetailRowData(name: AppString.assetDetail, value: ''),
                ],
              ),
              SizedBox(height: 16.h),
              CustomCardAssetDetail(
                title: AppString.financialDetails,
                icon: 'assets/icons/detail (7).png',
                rows: [
                  DetailRowData(
                    name: AppString.quantity,
                    value: '${assets.quantity ?? 0}',
                  ),
                  DetailRowData(
                    name: AppString.unitPrice,
                    value: '${assets.unitPriceUsd ?? 0} USD',
                  ),
                  DetailRowData(
                    name: AppString.totalPriceUsd,
                    value: '${assets.quantity * assets.unitPriceUsd} USD',
                  ),
                  DetailRowData(name: AppString.totalPriceKhr, value: ''),
                  DetailRowData(
                    name: AppString.fundSource,
                    value: '${assets.fundSource ?? ''}',
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              CustomCardAssetDetail(
                title: AppString.depreciation,
                icon: 'assets/icons/detail (2).png',
                rows: [
                  DetailRowData(
                    name: AppString.rate,
                    value: '${assets.depreciationRatePercent}%',
                  ),
                  DetailRowData(
                    name: AppString.date,
                    value: '${assets.depreciationDate}}',
                  ),
                  DetailRowData(
                    name: AppString.lifeTime,
                    value: '${assets.usefulLifeYears} years',
                  ),
                  DetailRowData(
                    name: AppString.salvageValue,
                    value: '${assets.salvageValueUsd} USD',
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              CustomCardAssetDetail(
                title: AppString.datesAndWarranty,
                icon: 'assets/icons/detail (4).png',
                rows: [
                  DetailRowData(
                    name: AppString.purchaseDate,
                    value: '${assets.purchaseDate}',
                  ),
                  DetailRowData(
                    name: AppString.warrantyPeriod,
                    value: '${assets.warrantyMonths} months',
                  ),
                  DetailRowData(
                    name: AppString.warrantyExpiry,
                    value:
                        '${assets.purchaseDate != null && assets.warrantyMonths != null ? DateTime.parse(assets.purchaseDate!).add(Duration(days: assets.warrantyMonths! * 30)) : ''}',
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              CustomCardAssetDetail(
                title: AppString.vendorApprove,
                icon: 'assets/icons/detail (5).png',
                rows: [
                  DetailRowData(
                    name: AppString.vendor,
                    value: '${assets.vendor?.name ?? ''}',
                  ),
                  DetailRowData(
                    name: AppString.approvedBy,
                    value: '${assets.approvedByName ?? ''}',
                  ),
                  DetailRowData(
                    name: AppString.approvalNote,
                    value: '${assets.approvalNote ?? ''}',
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildLocation(),
              SizedBox(height: 16.h),
              _buildQRCode(),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      label: AppString.editAsset,
                      icon: 'assets/icons/edit.png',
                      onTap: () =>
                          Get.toNamed(AppRoute.update, arguments: assets),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: CustomButtonOutline(
                      label: AppString.transfer,
                      icon: 'assets/icons/arrow_right.png',
                      onTap: () => Get.toNamed(AppRoute.transfer),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQRCode() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: Colors.grey.withValues(alpha: 0.2),
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset('assets/icons/detail (4).png', width: 20.w),
              SizedBox(width: 8.w),
              Text(AppString.location, style: AppTextStyle.bodyMedium),
            ],
          ),
          SizedBox(height: 18.h),
          Text('Head Office - LOLC Cambodia', style: AppTextStyle.bodySmall),
          SizedBox(height: 18.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            height: 298.h,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              color: AppColor.grey.withValues(alpha: 0.1),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Image.asset(
                      'assets/icons/detail (6).png',
                      width: 120.w,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text('ASSETS-64-QR', style: AppTextStyle.bodyMedium),
                  SizedBox(height: 16.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Text(
                      AppString.download,
                      style: AppTextStyle.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocation() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: Colors.grey.withValues(alpha: 0.2),
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset('assets/icons/detail (4).png', width: 20.w),
              SizedBox(width: 8.w),
              Text(AppString.location, style: AppTextStyle.bodyMedium),
            ],
          ),
          SizedBox(height: 18.h),
          Text('Head Office - LOLC Cambodia', style: AppTextStyle.bodySmall),
          SizedBox(height: 18.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            height: 192.h,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              color: AppColor.grey.withValues(alpha: 0.1),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/icons/detail (4).png', width: 70.w),
                  SizedBox(height: 16.h),
                  Text('Map View', style: AppTextStyle.bodyMedium),
                  Text('11.836723', style: AppTextStyle.bodySmall),
                  Text('83.838938', style: AppTextStyle.bodySmall),
                ],
              ),
            ),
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
          Text('កុំព្យូទ័រ', style: AppTextStyle.bodySmall),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}
