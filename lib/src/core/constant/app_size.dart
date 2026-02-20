import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppSize {
  AppSize._();

  static double get w1 => _width(1);
  static double get w2 => _width(2);
  static double get w4 => _width(4);
  static double get w8 => _width(8);
  static double get w16 => _width(16);
  static double get w32 => _width(32);
  static double get w64 => _width(64);
  static double get w128 => _width(128);
  static double get w256 => _width(256);

  static double get h1 => _height(1);
  static double get h2 => _height(2);
  static double get h4 => _height(4);
  static double get h8 => _height(8);
  static double get h16 => _height(16);
  static double get h32 => _height(32);
  static double get h64 => _height(64);
  static double get h128 => _height(128);
  static double get h256 => _height(256);

  static double get wPrimary => w16;
  static double get hPrimary => h16;

  static double _width(double value) => value.w;
  static double _height(double value) => value.h;
}
