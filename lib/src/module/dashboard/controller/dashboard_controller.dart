import 'package:asset/src/core/model/asset_model.dart';
import 'package:asset/src/module/dashboard/provider/dashbord_provider.dart';
import 'package:get/get.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_status.dart';

class DashboardController extends GetxController {
  final DashbordProvider _dashbordProvider = DashbordProvider();

  var assets = <AssetModel>[].obs;

  @override
  void onInit() {
    fetchAssets();
    super.onInit();
  }

  Future<void> fetchAssets() async {
    try {
      final fetchedAssets = await _dashbordProvider.getAssets();
      assets.value = fetchedAssets;
      update();
    } catch (e) {
      print('Error fetching assets: $e');
    }
  }

  final List<String> categories = [
    AppString.allCate,
    'Computer',
    'Laptop',
    'Printer',
  ];

  final List<String> statuses = [
    AppString.allStatus,
    ...AssetStatus.values.map((status) => status.label),
  ];

  String selectedCategory = AppString.allCate;
  AssetStatus? selectedStatus;

  String get selectedStatusLabel =>
      selectedStatus?.label ?? AppString.allStatus;

  List<AssetModel> get filteredAssets {
    return assets.where((asset) {
      final bool categoryMatched =
          selectedCategory == AppString.allCate ||
          asset.category?.name == selectedCategory;
      final bool statusMatched =
          selectedStatus == null || asset.status == selectedStatus;
      return categoryMatched && statusMatched;
    }).toList();
  }

  void updateCategory(String? value) {
    if (value == null || selectedCategory == value) {
      return;
    }
    selectedCategory = value;
    update();
  }

  void updateStatus(String? value) {
    if (value == null) {
      return;
    }
    selectedStatus = value == AppString.allStatus
        ? null
        : AssetStatusX.fromLabel(value);
    update();
  }
}
