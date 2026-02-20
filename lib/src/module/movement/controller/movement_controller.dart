import 'dart:developer';

import 'package:asset/src/core/constant/app_status.dart';
import 'package:asset/src/core/model/asset_movement_model.dart';
import 'package:asset/src/core/widgets/custom_reason_dialog.dart';
import 'package:asset/src/module/movement/model/movement_tab_model.dart';
import 'package:asset/src/module/movement/provider/movement_provider.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class MovementController extends GetxController {
  final MovementProvider _movementProvider = MovementProvider();

  var movements = <AssetMovementModel>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    getMovements();
    super.onInit();
  }

  Future<void> getMovements() async {
    try {
      isLoading(true);
      movements.value = await _movementProvider.getMovementByStatus(selectedTab);
      update();
    } on DioException catch (e) {
      log(error: e.toString(), 'Failed to fetch movements');
      errorMessage(e.message);
      update();
    } finally {
      isLoading(false);
      update();
    }
  }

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
    getMovements();
  }

  void reasonDialog() {
    Get.dialog(const CustomReasonDialog());
  }
}
