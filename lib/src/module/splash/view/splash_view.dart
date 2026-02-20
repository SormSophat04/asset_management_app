import 'package:asset/src/core/config/app_flavor_config.dart';
import 'package:asset/src/core/route/app_route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildBody());
  }

  Widget _buildBody() {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoute.mainLayout),
      child: Center(
        child: Container(
          height: 80,
          width: 80,
          color: Colors.blueAccent,
          alignment: Alignment.center,
          child: Text(AppFlavorConfig.flavor.baseUrl),
        ),
      ),
    );
  }
}
