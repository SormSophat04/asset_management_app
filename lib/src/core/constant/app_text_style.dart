import 'package:asset/src/core/constant/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyle {
  static TextStyle get title => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w500,
    fontFamily: 'Arimo',
  );

  static TextStyle get bodyMedium => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: 'Arimo',
    color: Colors.black,
  );
  static TextStyle get bodyMediumBlack => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: 'Arimo',
    color: Colors.black,
  );

  static TextStyle get bodyCardGrey => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: 'Arimo',
    color: Colors.grey,
  );

  static TextStyle get bodySmall => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: 'Arimo',
    color: Colors.grey,
  );

  static TextStyle get labelMedium => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: 'Arimo',
    color: AppColor.grey,
  );
}
