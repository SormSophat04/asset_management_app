import 'package:asset/src/core/constant/app_status.dart';
import 'package:asset/src/core/widgets/custom_reason_dialog.dart';
import 'package:asset/src/module/movement/model/movement_tab_model.dart';
import 'package:get/get.dart';

class MovementController extends GetxController {
  final List<MovementTabModel> tabs = const [
    MovementTabModel(status: MovementStatus.pending, count: 12),
    MovementTabModel(status: MovementStatus.rejected, count: 9),
    MovementTabModel(status: MovementStatus.completed, count: 14),
  ];

  MovementStatus selectedTab = MovementStatus.pending;

  void updateTab(MovementStatus status) {
    if (selectedTab == status) {
      return;
    }
    selectedTab = status;
    update();
  }

  void reasonDialog() {
    Get.dialog(const CustomReasonDialog());
  }
}
