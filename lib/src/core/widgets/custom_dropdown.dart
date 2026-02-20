import 'package:asset/src/core/constant/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDropdown extends StatelessWidget {
  final String value;
  final List<String> options;
  final IconData? prefixIcon;
  final ValueChanged<String?> onChanged;
  const CustomDropdown({
    super.key,
    required this.value,
    required this.options,
    this.prefixIcon,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: AppColor.grey.withValues(alpha: 0.1),
        // border: Border.all(color: AppColor.grey.withValues(alpha: 0.2), width: 1.w),
        borderRadius: BorderRadius.circular(8.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          if (prefixIcon != null) ...[
            Icon(prefixIcon, color: const Color(0xFF6B7280), size: 20.sp),
            SizedBox(width: 12.w),
          ],
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                isExpanded: true,
                isDense: true,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: const Color(0xFF9CA3AF),
                ),
                style: TextStyle(
                  color: const Color(0xFF111827),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
                items: options.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFF111827),
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
