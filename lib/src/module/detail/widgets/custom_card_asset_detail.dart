import 'package:asset/src/core/constant/app_status.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailRowData {
  final String name;
  final String value;

  const DetailRowData({required this.name, required this.value});
}

class CustomCardAssetDetail extends StatelessWidget {
  final String title;
  final String icon;
  final List<DetailRowData> rows;
  final AssetStatus? status;

  const CustomCardAssetDetail({
    super.key,
    required this.title,
    required this.icon,
    required this.rows,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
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
        children: [
          Row(
            children: [
              Image.asset(icon, width: 20.w),
              SizedBox(width: 8.w),
              Text(
                title,
                style: AppTextStyle.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.start,
              ),
            ],
          ),
          SizedBox(height: 20.h),
          for (int i = 0; i < rows.length; i++) ...[
            if (i > 0) Divider(height: 25.h),
            _buildRow(rows[i].name, rows[i].value),
          ],
          if (status != null) ...[
            Divider(height: 25.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppString.status, style: AppTextStyle.bodyCardGrey),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14.r),
                    color: status!.color.withValues(alpha: 0.1),
                  ),
                  child: Text(
                    status!.label,
                    style: TextStyle(
                      color: status!.color,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Arimo',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(String name, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name, style: AppTextStyle.bodyCardGrey),
        Expanded(
          child: SizedBox(
            child: Text(
              value,
              style: AppTextStyle.bodyMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
            ),
          ),
        ),
      ],
    );
  }
}
