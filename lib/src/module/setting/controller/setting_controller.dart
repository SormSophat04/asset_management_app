import 'package:get/get.dart';

class SettingController extends GetxController {
  bool isNotificationEnabled = true;

  void toggleNotification(bool value) {
    isNotificationEnabled = value;
    update();
  }
}
