import 'dart:developer';

import 'package:asset/src/core/model/asset_model.dart';
import 'package:asset/src/core/model/category_model.dart';
import 'package:asset/src/module/asset_form/provider/asset_form_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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

  final AssetFormProvider _assetFormProvider = AssetFormProvider();
  AssetModel? _initialAsset;
  final Map<String, String> _categoryIdByName = <String, String>{};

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

  List<TextEditingController> get _controllers => <TextEditingController>[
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

  Future<void> _runRequest({
    required String action,
    required Future<void> Function() request,
    VoidCallback? onSuccess,
    VoidCallback? onComplete,
  }) async {
    try {
      await request();
      onSuccess?.call();
    } on DioException catch (e) {
      _showRequestError(action, e);
    } catch (e) {
      log('Failed to $action asset: $e', name: 'AssetFormController');
      _showError('Failed to $action asset: $e');
    } finally {
      onComplete?.call();
    }
  }

  Map<String, dynamic> _buildPayload() {
    final bool isCreate = _initialAsset == null;
    final Map<String, dynamic> payload = _initialAssetBasePayload();

    _applyEditablePayloadFields(payload);
    _applyResolvedPayloadFields(payload);
    _cleanupPayload(payload, isCreate: isCreate);

    return payload;
  }

  Map<String, dynamic> _initialAssetBasePayload() {
    return _initialAsset?.toBody(
          includeId: false,
          includeAuditFields: false,
          includeRelations: false,
        ) ??
        <String, dynamic>{};
  }

  void _applyEditablePayloadFields(Map<String, dynamic> payload) {
    payload['name_en'] =
        _normalizedText(assetNameEnglishController.text) ??
        payload['name_en'] ??
        '';
    payload['name_km'] = _normalizedText(assetNameKhmerController.text);
    payload['model'] = _normalizedText(modelController.text);
    payload['reference'] = _normalizedText(referenceController.text);
    payload['serial_number'] = _normalizedText(serialNumberController.text);
    payload['asset_detail'] = _normalizedText(assetDetailController.text);
    payload['quantity'] =
        _tryParseInt(quantityController.text) ?? payload['quantity'] ?? 1;
    payload['unit_price_usd'] =
        _tryParseDouble(unitAmountUsdController.text) ??
        payload['unit_price_usd'] ??
        0;
    payload['total_price_khr'] = _tryParseDouble(totalPriceKhrController.text);
    payload['fund_source'] = _normalizedText(fundSourceController.text);
    payload['depreciation_rate_percent'] = _tryParseDouble(
      depreciationRateController.text,
    );
    payload['useful_life_years'] = _tryParseInt(usefulLifeYearsController.text);
    payload['warranty_months'] = _tryParseInt(warrantyMonthsController.text);
    payload['salvage_value_usd'] = _tryParseDouble(
      salvageValueUsdController.text,
    );
    payload['purchase_date'] = _normalizedDateText(purchaseDateController.text);
    payload['depreciation_date'] = _normalizedDateText(
      depreciationDateController.text,
    );
    payload['approved_by_name'] = _normalizedText(approvedByController.text);
    payload['approval_note'] = _normalizedText(approvalNoteController.text);
  }

  void _applyResolvedPayloadFields(Map<String, dynamic> payload) {
    payload['category_id'] = _resolveCategoryId() ?? '';
    payload['department_id'] = _resolveDepartmentId();
    payload['vendor_id'] = _resolveVendorId();
    payload['is_second_hand'] = selectedSecondHand == 'Yes';
    payload['status'] = _initialAsset?.status ?? 'pending';
    payload['asset_code'] =
        _initialAsset?.assetCode ?? _buildFallbackAssetCode();
  }

  void _cleanupPayload(Map<String, dynamic> payload, {required bool isCreate}) {
    payload.removeWhere(
      (String key, dynamic value) =>
          value == null ||
          (value is String &&
              value.isEmpty &&
              !_requiredPayloadKeys.contains(key)),
    );

    // Managed/generated by backend.
    payload.remove('total_price_usd');

    if (isCreate && (payload['department_id'] as String? ?? '').isEmpty) {
      payload.remove('department_id');
    }
    if (isCreate && (payload['vendor_id'] as String? ?? '').isEmpty) {
      payload.remove('vendor_id');
    }
  }

  String? _getAssetIdFromArguments() {
    final dynamic arguments = Get.arguments;

    if (arguments is AssetModel) {
      return arguments.id;
    }
    if (arguments is Map) {
      final dynamic asset = arguments['asset'];
      if (asset is AssetModel) {
        return asset.id;
      }

      final dynamic id = arguments['id'];
      if (id != null) {
        return id.toString();
      }
    }

    return null;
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

  Future<void> _loadCategories({
    String? preferredCategoryId,
    String? preferredCategoryName,
  }) async {
    isLoadingCategories = true;
    update();

    try {
      final List<CategoryModel> categories = await _assetFormProvider
          .getCategories();
      if (categories.isEmpty) {
        return;
      }

      final List<String> names = <String>[];
      _categoryIdByName.clear();

      for (final CategoryModel category in categories) {
        final String name = category.name.trim();
        if (name.isEmpty || names.contains(name)) {
          continue;
        }
        names.add(name);
        _categoryIdByName[name] = category.id;
      }

      if (names.isEmpty) {
        return;
      }

      categoryOptions
        ..clear()
        ..addAll(names);

      String? selectedName;
      if (preferredCategoryId != null && preferredCategoryId.isNotEmpty) {
        selectedName = _findCategoryNameById(preferredCategoryId);
      }

      final String? normalizedPreferredName = preferredCategoryName?.trim();
      if ((selectedName == null || selectedName.isEmpty) &&
          normalizedPreferredName != null &&
          normalizedPreferredName.isNotEmpty) {
        selectedName = normalizedPreferredName;
        _ensureOption(selectedName, categoryOptions);
      }

      if (selectedName != null && selectedName.isNotEmpty) {
        selectedCategory = selectedName;
        if (preferredCategoryId != null && preferredCategoryId.isNotEmpty) {
          _categoryIdByName[selectedName] = preferredCategoryId;
        }
      } else if (!categoryOptions.contains(selectedCategory)) {
        selectedCategory = categoryOptions.first;
      }
    } on DioException catch (e) {
      log(
        'Failed to load categories: ${_extractErrorMessage(e)}',
        name: 'AssetFormController',
      );
    } catch (e) {
      log('Failed to load categories: $e', name: 'AssetFormController');
    } finally {
      isLoadingCategories = false;
      update();
    }
  }

  String? _findCategoryNameById(String categoryId) {
    for (final MapEntry<String, String> entry in _categoryIdByName.entries) {
      if (entry.value == categoryId) {
        return entry.key;
      }
    }
    return null;
  }

  void _applyAssetValues(AssetModel asset) {
    assetNameEnglishController.text = asset.nameEn;
    assetNameKhmerController.text = asset.nameKm ?? '';
    modelController.text = asset.model ?? '';
    referenceController.text = asset.reference ?? '';
    serialNumberController.text = asset.serialNumber ?? '';
    assetDetailController.text = asset.assetDetail ?? '';
    quantityController.text = asset.quantity.toString();
    unitAmountUsdController.text = asset.unitPriceUsd.toString();
    totalPriceKhrController.text = _toText(asset.totalPriceKhr);
    totalPriceUsdController.text = _toText(asset.totalPriceUsd);
    fundSourceController.text = asset.fundSource ?? '';
    depreciationRateController.text = _toText(asset.depreciationRatePercent);
    usefulLifeYearsController.text = _toText(asset.usefulLifeYears);
    purchaseDateController.text = _formatDate(asset.purchaseDate);
    depreciationDateController.text = _formatDate(asset.depreciationDate);
    warrantyMonthsController.text = _toText(asset.warrantyMonths);
    salvageValueUsdController.text = _toText(asset.salvageValueUsd);
    vendorController.text = asset.vendor?.name ?? '';
    approvedByController.text = asset.approvedByName ?? '';
    approvalNoteController.text = asset.approvalNote ?? '';
    selectedSecondHand = asset.isSecondHand ? 'Yes' : 'No';

    _setCategory(asset.category?.name);
    _setDepartment(asset.department?.name);
  }

  void _resetFormFields() {
    _initialAsset = null;
    for (final TextEditingController controller in _controllers) {
      controller.clear();
    }

    selectedCategory = categoryOptions.first;
    selectedDepartment = departmentOptions.first;
    selectedSecondHand = secondHandOptions.first;
    update();
  }

  void _setCategory(String? value) {
    selectedCategory = _sanitizeSelection(
      value: value,
      options: categoryOptions,
    );
  }

  void _setDepartment(String? value) {
    selectedDepartment = _sanitizeSelection(
      value: value,
      options: departmentOptions,
    );
  }

  String _sanitizeSelection({
    required String? value,
    required List<String> options,
  }) {
    final String? normalized = value?.trim();
    if (normalized == null || normalized.isEmpty) {
      return options.first;
    }
    _ensureOption(normalized, options);
    return normalized;
  }

  void _ensureOption(String value, List<String> options) {
    if (!options.contains(value)) {
      options.insert(0, value);
    }
  }

  String _formatDate(DateTime? value) {
    if (value == null) {
      return '';
    }
    final String month = value.month.toString().padLeft(2, '0');
    final String day = value.day.toString().padLeft(2, '0');
    return '${value.year}-$month-$day';
  }

  String _toText(Object? value) {
    if (value == null) {
      return '';
    }
    return value.toString();
  }

  String _buildFallbackAssetCode() {
    final int timestamp = DateTime.now().millisecondsSinceEpoch;
    return 'ASSET-$timestamp';
  }

  String? _normalizedText(String value) {
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  String? _normalizedDateText(String value) {
    final String? raw = _normalizedText(value);
    if (raw == null) {
      return null;
    }
    final DateTime? parsed = DateTime.tryParse(raw);
    if (parsed == null) {
      return raw;
    }
    return parsed.toIso8601String();
  }

  int? _tryParseInt(String value) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return int.tryParse(trimmed);
  }

  double? _tryParseDouble(String value) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return double.tryParse(trimmed);
  }

  String? _resolveCategoryId() {
    final String selected = selectedCategory.trim();
    if (selected.isEmpty) {
      return _initialAsset?.categoryId;
    }

    final String? mappedCategoryId = _categoryIdByName[selected];
    if (mappedCategoryId != null && mappedCategoryId.isNotEmpty) {
      return mappedCategoryId;
    }

    if (_looksLikeDatabaseId(selected)) {
      return selected;
    }

    return _initialAsset?.categoryId;
  }

  String? _resolveDepartmentId() {
    return _resolveSelectionId(
      selectedValue: selectedDepartment,
      initialValue: _initialAsset?.departmentId,
    );
  }

  String? _resolveSelectionId({
    required String selectedValue,
    required String? initialValue,
  }) {
    if (initialValue != null && !_looksLikeDatabaseId(selectedValue)) {
      return initialValue;
    }
    final String selected = selectedValue.trim();
    if (selected.isNotEmpty) {
      return selected;
    }
    return null;
  }

  String? _resolveVendorId() {
    if (_initialAsset != null) {
      return _initialAsset!.vendorId;
    }
    final String? vendorText = _normalizedText(vendorController.text);
    if (vendorText != null && _looksLikeDatabaseId(vendorText)) {
      return vendorText;
    }
    return null;
  }

  bool _looksLikeDatabaseId(String value) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return false;
    }
    final RegExp uuidPattern = RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-5][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$',
    );
    final RegExp numericPattern = RegExp(r'^\d+$');
    return uuidPattern.hasMatch(trimmed) || numericPattern.hasMatch(trimmed);
  }

  String? _validateCreateInput() {
    if (_normalizedText(assetNameEnglishController.text) == null) {
      return 'Asset Name (English) is required.';
    }

    final String? categoryId = _resolveCategoryId();
    if (categoryId == null || categoryId.isEmpty) {
      return 'Category is required.';
    }

    if (_tryParseInt(quantityController.text) == null) {
      return 'Quantity must be a valid number.';
    }

    if (_tryParseDouble(unitAmountUsdController.text) == null) {
      return 'Unit Amount (USD) must be a valid number.';
    }

    return null;
  }

  void _showRequestError(String action, DioException error) {
    final String message = _extractErrorMessage(error);
    log('Failed to $action asset: $message', name: 'AssetFormController');
    _showError('Failed to $action asset: $message');
  }

  String _extractErrorMessage(DioException error) {
    final Map<String, dynamic>? data = _asStringKeyMap(error.response?.data);
    if (data != null) {
      final dynamic message = data['message'] ?? data['error'];
      if (message != null && message.toString().trim().isNotEmpty) {
        return message.toString();
      }
    }

    final String asString = error.toString().trim();
    if (asString.isNotEmpty) {
      return asString;
    }

    return 'Unknown error';
  }

  Map<String, dynamic>? _asStringKeyMap(dynamic value) {
    if (value is! Map) {
      return null;
    }
    final Map<String, dynamic> normalized = <String, dynamic>{};
    value.forEach((dynamic key, dynamic val) {
      if (key != null) {
        normalized[key.toString()] = val;
      }
    });
    return normalized;
  }

  void _showError(String message) {
    Get.snackbar('Error', message);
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

  void _updateSelection({
    required String? value,
    required String currentValue,
    required ValueChanged<String> onChanged,
  }) {
    if (value == null || currentValue == value) {
      return;
    }
    onChanged(value);
    update();
  }

  @override
  void onClose() {
    for (final TextEditingController controller in _controllers) {
      controller.dispose();
    }
    super.onClose();
  }
}
