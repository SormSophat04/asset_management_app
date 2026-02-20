import 'package:get/get.dart';

class TransferController extends GetxController {
  final List<String> locations = const ['Option 1', 'Option 2', 'Option 3'];

  String selectedFrom = 'Option 1';
  String selectedTo = 'Option 1';

  void updateFrom(String? value) {
    if (value == null || selectedFrom == value) {
      return;
    }
    selectedFrom = value;
    update();
  }

  void updateTo(String? value) {
    if (value == null || selectedTo == value) {
      return;
    }
    selectedTo = value;
    update();
  }
}
