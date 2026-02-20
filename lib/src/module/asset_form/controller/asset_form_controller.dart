import 'dart:developer';

import 'package:asset/src/core/model/asset_model.dart';
import 'package:asset/src/core/model/category_model.dart';
import 'package:asset/src/module/asset_form/provider/asset_form_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

part 'asset_form_controller_internal.dart';

class AssetFormController extends GetxController {
  static const List<String> _defaultCategoryOptions = <String>[
    'Select Category',
  ];
  static const List<String> _defaultDepartmentOptions = <String>[
    'Option 1',
    'Option 2',
    'Option 3',
  ];
  static const List<String> _defaultSecondHandOptions = <String>['No', 'Yes'];
  static const Set<String> _requiredPayloadKeys = <String>{
    'name_en',
    'category_id',
    'status',
    'asset_code',
    'quantity',
    'unit_price_usd',
    'is_second_hand',
  };
  static final RegExp _uuidPattern = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-5][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$',
  );
  static final RegExp _numericIdPattern = RegExp(r'^\d+$');

  final AssetFormProvider _assetFormProvider = AssetFormProvider();
  final Map<String, String> _categoryIdByName = <String, String>{};
  AssetModel? _initialAsset;

  final List<String> categoryOptions = List<String>.from(
    _defaultCategoryOptions,
  );
  final List<String> departmentOptions = List<String>.from(
    _defaultDepartmentOptions,
  );
  final List<String> secondHandOptions = List<String>.from(
    _defaultSecondHandOptions,
  );

  String selectedCategory = _defaultCategoryOptions.first;
  String selectedDepartment = _defaultDepartmentOptions.first;
  String selectedSecondHand = _defaultSecondHandOptions.first;
  bool isLoadingCategories = false;

  final TextEditingController assetNameEnglishController =
      TextEditingController();
  final TextEditingController assetNameKhmerController =
      TextEditingController();
  final TextEditingController modelController = TextEditingController();
  final TextEditingController referenceController = TextEditingController();
  final TextEditingController serialNumberController = TextEditingController();
  final TextEditingController assetDetailController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController unitAmountUsdController = TextEditingController();
  final TextEditingController totalPriceKhrController = TextEditingController();
  final TextEditingController totalPriceUsdController = TextEditingController();
  final TextEditingController fundSourceController = TextEditingController();
  final TextEditingController depreciationRateController =
      TextEditingController();
  final TextEditingController usefulLifeYearsController =
      TextEditingController();
  final TextEditingController warrantyMonthsController =
      TextEditingController();
  final TextEditingController salvageValueUsdController =
      TextEditingController();
  final TextEditingController vendorController = TextEditingController();
  final TextEditingController approvedByController = TextEditingController();
  final TextEditingController approvalNoteController = TextEditingController();
  final TextEditingController purchaseDateController = TextEditingController();
  final TextEditingController depreciationDateController =
      TextEditingController();

  late final List<TextEditingController> _controllers = <TextEditingController>[
    assetNameEnglishController,
    assetNameKhmerController,
    modelController,
    referenceController,
    serialNumberController,
    assetDetailController,
    quantityController,
    unitAmountUsdController,
    totalPriceKhrController,
    totalPriceUsdController,
    fundSourceController,
    depreciationRateController,
    usefulLifeYearsController,
    purchaseDateController,
    depreciationDateController,
    warrantyMonthsController,
    salvageValueUsdController,
    vendorController,
    approvedByController,
    approvalNoteController,
  ];

  Future<void> createAsset() async {
    final String? validationMessage = _validateCreateInput();
    if (validationMessage != null) {
      _showError(validationMessage);
      return;
    }

    await _runRequest(
      action: 'create',
      request: () => _assetFormProvider.createAsset(_buildPayload()),
      onSuccess: () => Get.back(result: true),
    );
  }

  Future<void> updateAsset() async {
    final String? assetId = _getAssetIdFromArguments();
    if (assetId == null || assetId.isEmpty) {
      _showError('Asset ID is missing for update.');
      return;
    }

    await _runRequest(
      action: 'update',
      request: () => _assetFormProvider.updateAsset(assetId, _buildPayload()),
      onSuccess: () => Get.back(result: true),
      onComplete: update,
    );
  }

  void initialize({AssetModel? asset}) {
    _initialAsset = asset;
    if (asset == null) {
      _resetFormFields();
      _loadCategories();
      return;
    }

    _applyAssetValues(asset);
    _loadCategories(
      preferredCategoryId: asset.categoryId,
      preferredCategoryName: asset.category?.name,
    );
    update();
  }

  void updateCategory(String? value) {
    _updateSelection(
      value: value,
      currentValue: selectedCategory,
      onChanged: (String next) => selectedCategory = next,
    );
  }

  void updateDepartment(String? value) {
    _updateSelection(
      value: value,
      currentValue: selectedDepartment,
      onChanged: (String next) => selectedDepartment = next,
    );
  }

  void updateSecondHand(String? value) {
    _updateSelection(
      value: value,
      currentValue: selectedSecondHand,
      onChanged: (String next) => selectedSecondHand = next,
    );
  }

  @override
  void onClose() {
    for (final TextEditingController controller in _controllers) {
      controller.dispose();
    }
    super.onClose();
  }
}
