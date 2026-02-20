import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateAssetController extends GetxController {
  final List<String> options = const ['Option 1', 'Option 2', 'Option 3'];

  String selectedCategory = 'Option 1';
  String selectedDepartment = 'Option 1';
  String selectedSecondHand = 'Option 1';

  final TextEditingController purchaseDateController = TextEditingController();
  final TextEditingController depreciationDateController =
      TextEditingController();

  void updateCategory(String? value) {
    if (value == null || selectedCategory == value) {
      return;
    }
    selectedCategory = value;
    update();
  }

  void updateDepartment(String? value) {
    if (value == null || selectedDepartment == value) {
      return;
    }
    selectedDepartment = value;
    update();
  }

  void updateSecondHand(String? value) {
    if (value == null || selectedSecondHand == value) {
      return;
    }
    selectedSecondHand = value;
    update();
  }

  @override
  void onClose() {
    purchaseDateController.dispose();
    depreciationDateController.dispose();
    super.onClose();
  }
}
