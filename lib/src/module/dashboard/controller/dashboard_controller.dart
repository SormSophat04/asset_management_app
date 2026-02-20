import 'dart:developer';

import 'package:asset/src/core/model/asset_model.dart';
import 'package:asset/src/module/dashboard/provider/dashbord_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:asset/src/core/constant/app_string.dart';
import 'package:asset/src/core/constant/app_status.dart';

class DashboardController extends GetxController {
  final DashbordProvider _dashbordProvider = DashbordProvider();

  final TextEditingController searchController = TextEditingController();

  var assets = <AssetModel>[].obs;
  var isLoading = false.obs;
  var isError = false.obs;

  @override
  void onInit() {
    fetchAssets();
    super.onInit();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> fetchAssets() async {
    try {
      isLoading.value = true;
      final fetchedAssets = await _dashbordProvider.getAssets();
      assets.value = fetchedAssets;
      isLoading.value = false;
      isError.value = false;
      update();
    } on DioException catch (e) {
      isError.value = true;
      log('Error fetching assets: ${e.message}');
      update();
    } finally {
      isLoading.value = false;
      update();
    }
  }

  void updateSearch(String value) {
    searchQuery = value;
    update();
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
  String searchQuery = '';

  String get selectedStatusLabel =>
      selectedStatus?.label ?? AppString.allStatus;

  List<AssetModel> get filteredAssets {
    return assets.where((asset) {
      final String query = searchQuery.trim().toLowerCase();
      final AssetStatus? assetStatus = AssetStatusX.fromValue(asset.status);
      final bool categoryMatched =
          selectedCategory == AppString.allCate ||
          asset.category?.name == selectedCategory;
      final bool statusMatched =
          selectedStatus == null || assetStatus == selectedStatus;
      final bool searchMatched =
          query.isEmpty ||
          asset.id.toLowerCase().contains(query) ||
          asset.assetCode.toLowerCase().contains(query) ||
          asset.nameEn.toLowerCase().contains(query) ||
          (asset.model ?? '').toLowerCase().contains(query) ||
          (asset.serialNumber ?? '').toLowerCase().contains(query) ||
          (asset.category?.name ?? '').toLowerCase().contains(query);

      return categoryMatched && statusMatched && searchMatched;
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
