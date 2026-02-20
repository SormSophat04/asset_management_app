import 'package:asset/src/core/constant/app_color.dart';
import 'package:asset/src/core/constant/app_status.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/route/app_route.dart';
import 'package:asset/src/module/movement/controller/movement_controller.dart';
import 'package:asset/src/module/movement/widgets/custom_card_movement.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MovementView extends StatelessWidget {
  const MovementView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MovementController>(
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(120.w),
          child: Padding(
            padding: EdgeInsets.only(top: 40.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Text(
                    AppString.movement,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Arimo',
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                _buildTab(controller: controller),
              ],
            ),
          ),
        ),
        body: ListView.builder(
          itemCount: controller.movements.length,
          physics: BouncingScrollPhysics(),
          itemBuilder: (context, index) => GestureDetector(
            onTap: () => Get.toNamed(
              AppRoute.movementDetail,
              arguments: controller.movements[index],
            ),
            child: CustomCardMovement(controller: controller, index: index),
          ),
        ),
      ),
    );
  }

  Widget _buildTab({required MovementController controller}) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: controller.tabs.map((tab) {
          final MovementStatus status = tab.status;
          final int count = tab.count;
          final bool isActive = controller.selectedTab == status;
          return Padding(
            padding: EdgeInsets.only(right: 12.0.w),
            child: GestureDetector(
              onTap: () {
                controller.updateTab(status);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: isActive ? AppColor.primary : Colors.white,
                  borderRadius: BorderRadius.circular(30.r),
                  border: Border.all(
                    color: isActive
                        ? AppColor.primary
                        : const Color(0xFFE5E7EB),
                    width: 1.5.w,
                  ),
                ),
                child: Text(
                  '${status.label} ($count)',
                  style: TextStyle(
                    color: isActive ? Colors.white : const Color(0xFF374151),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Arimo',
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
