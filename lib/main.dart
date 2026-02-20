import 'package:asset/src/core/binding/app_binding.dart';
import 'package:asset/src/core/route/app_page.dart';
import 'package:asset/src/core/route/app_route.dart';
import 'package:asset/src/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: MediaQuery.of(context).size.width > 600
          ? Size(800, 1340)
          : ScreenUtil.defaultSize,
      useInheritedMediaQuery: true,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          initialBinding: AppBinding(),
          initialRoute: AppRoute.splash,
          getPages: AppPages.pages,
        );
      },
    );
  }
}
