import 'package:asset/src/core/constant/app_color.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  static const List<_NotificationItem> _notifications = [
    _NotificationItem(
      icon: 'assets/icons/notification (1).png',
      title: 'Transfer Completed',
      isUnread: true,
    ),
    _NotificationItem(
      icon: 'assets/icons/notification (2).png',
      title: 'Transfer Confirmation',
      isUnread: true,
    ),
    _NotificationItem(
      icon: 'assets/icons/notification (3).png',
      title: 'Transfer Rejected',
    ),
    _NotificationItem(
      icon: 'assets/icons/detail (4).png',
      title: 'Maintenance Scheduled',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.h),
        child: _buildHeader(),
      ),
      body: ListView.builder(
        itemCount: _notifications.length,
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        itemBuilder: (context, index) => _buildCard(_notifications[index]),
      ),
    );
  }

  Widget _buildCard(_NotificationItem item) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: item.isUnread ? AppColor.primary : Colors.grey.shade300,
          width: 1.w,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 44.h,
            width: 44.w,
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: _statusColor(item.title).withAlpha(30),
            ),
            child: Image.asset(item.icon, color: _statusColor(item.title)),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Computer (ID: 65) successfully transferred to Branch Office',
                  style: AppTextStyle.bodyMediumBlack,
                ),
                SizedBox(height: 4.h),
                Text('just now', style: AppTextStyle.bodySmall),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          if (item.isUnread)
            Container(
              height: 8.h,
              width: 8.w,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.primary,
              ),
            ),
        ],
      ),
    );
  }

  Color _statusColor(String statusName) {
    switch (statusName) {
      case 'Transfer Completed':
        return Colors.green;
      case 'Transfer Confirmation':
        return Colors.grey;
      case 'Transfer Rejected':
        return const Color(0xFFF54900);
      case 'Maintenance Scheduled':
        return AppColor.primary;
      default:
        return Colors.grey;
    }
  }

  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(top: 40.h, left: 16.w, right: 16.w),
      child: Text(
        AppString.notification,
        style: TextStyle(
          fontSize: 25.sp,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
    );
  }
}

class _NotificationItem {
  final String icon;
  final String title;
  final bool isUnread;

  const _NotificationItem({
    required this.icon,
    required this.title,
    this.isUnread = false,
  });
}
