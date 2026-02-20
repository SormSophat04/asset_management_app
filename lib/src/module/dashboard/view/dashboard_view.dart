import 'package:asset/src/core/constant/app_color.dart';
import 'package:asset/src/core/constant/app_status.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:asset/src/core/model/asset_model.dart';
import 'package:asset/src/core/route/app_route.dart';
import 'package:asset/src/core/widgets/custom_dropdown.dart';
import 'package:asset/src/module/dashboard/controller/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (controller) {
        final List<AssetModel> visibleAssets = controller.filteredAssets;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(180.h),
            child: Padding(
              padding: EdgeInsets.only(top: 40.h, left: 16.w, right: 16.w),
              child: Column(
                children: [
                  _buildHeader(),
                  SizedBox(height: 16.h),
                  _buildSearch(
                    controller: controller,
                    hintText: AppString.search,
                  ),
                  SizedBox(height: 16.h),
                  _buildFilterLayout(controller),
                ],
              ),
            ),
          ),
          body: visibleAssets.isEmpty
              ? const Center(child: Text('No assets found'))
              : ListView.builder(
                  itemCount: visibleAssets.length,
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () => Get.toNamed(
                      AppRoute.detail,
                      arguments: visibleAssets[index],
                    ),
                    child: _buildCard(visibleAssets[index], controller),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildCard(AssetModel asset, DashboardController controller) {
    final AssetStatus? assetStatus = AssetStatusX.fromValue(asset.status);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.all(16.r),
      // height: 130.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: AppColor.grey.withValues(alpha: 0.3),
          width: 1.w,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 64.w,
            height: 64.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              color: AppColor.black.withValues(alpha: 0.2),
            ),
            child: Padding(
              padding: EdgeInsets.all(14.0.r),
              child: Image.asset('assets/images/image.png'),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 90.w,
                      child: Text(
                        '${AppString.id}${asset.id}',
                        style: AppTextStyle.bodyMedium,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14.r),
                        color: (assetStatus?.color ?? AppColor.grey).withValues(
                          alpha: 0.1,
                        ),
                      ),
                      child: Text(
                        assetStatus?.label ?? asset.status,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: assetStatus?.color ?? AppColor.grey,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Arimo',
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(asset.nameEn, style: AppTextStyle.labelMedium),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${AppString.model}${asset.model}',
                      style: AppTextStyle.labelMedium,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${AppString.qty}${asset.quantity}',
                      style: AppTextStyle.labelMedium,
                    ),
                    Text(
                      '\$${asset.unitPriceUsd}',
                      style: AppTextStyle.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Text(
          AppString.appName,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'Arimo',
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoute.add),
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: AppColor.primary,
            ),
            child: Icon(Icons.add, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildSearch({
    required DashboardController controller,
    String? hintText,
  }) {
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(8.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          Image.asset(
            'assets/icons/search.png',
            width: 26.w,
            height: 26.h,
            color: AppColor.grey,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.updateSearch,
              cursorColor: AppColor.primary,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: const Color(0xFF6B7280),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterLayout(DashboardController controller) {
    return Row(
      children: [
        Expanded(
          child: CustomDropdown(
            value: controller.selectedCategory,
            options: controller.categories,
            prefixIcon: Icons.filter_alt_outlined,
            onChanged: controller.updateCategory,
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: CustomDropdown(
            value: controller.selectedStatusLabel,
            options: controller.statuses,
            onChanged: controller.updateStatus,
          ),
        ),
      ],
    );
  }
}
