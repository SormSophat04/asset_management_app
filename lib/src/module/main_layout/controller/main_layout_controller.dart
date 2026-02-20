import 'package:get/get.dart';

class MainLayoutController extends GetxController {
  int selectedIndex = 0;

  void selectIndex(int index) {
    if (selectedIndex == index) {
      return;
    }
    selectedIndex = index;
    update();
  }
}
