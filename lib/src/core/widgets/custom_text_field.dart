import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final bool isDescription;
  final TextEditingController? controller;
  final String? hintText;
  final bool readOnly;

  const CustomTextField({
    super.key,
    this.isDescription = false,
    this.controller,
    this.hintText,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      height: isDescription ? 100.h : 36.h,
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
        // border: Border.all(color: Colors.grey.withValues(alpha: 0.2), width: 1.w),
      ),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        maxLines: isDescription ? 5 : 1,
        textAlignVertical: TextAlignVertical.center,
        style: TextStyle(fontSize: 14.sp),
        decoration: InputDecoration(
          hintText: hintText,
          border: InputBorder.none,
          isDense: true,
        ),
      ),
    );
  }
}
