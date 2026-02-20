part of 'asset_form_controller.dart';

extension _AssetFormControllerInternal on AssetFormController {
  Map<String, TextEditingController> get _textPayloadControllers =>
      <String, TextEditingController>{
        'name_km': assetNameKhmerController,
        'model': modelController,
        'reference': referenceController,
        'serial_number': serialNumberController,
        'asset_detail': assetDetailController,
        'fund_source': fundSourceController,
        'approved_by_name': approvedByController,
        'approval_note': approvalNoteController,
      };

  Map<String, TextEditingController> get _doublePayloadControllers =>
      <String, TextEditingController>{
        'total_price_khr': totalPriceKhrController,
        'depreciation_rate_percent': depreciationRateController,
        'salvage_value_usd': salvageValueUsdController,
      };

  Map<String, TextEditingController> get _intPayloadControllers =>
      <String, TextEditingController>{
        'useful_life_years': usefulLifeYearsController,
        'warranty_months': warrantyMonthsController,
      };

  Map<String, TextEditingController> get _datePayloadControllers =>
      <String, TextEditingController>{
        'purchase_date': purchaseDateController,
        'depreciation_date': depreciationDateController,
      };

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
    _assignNormalizedText(payload, _textPayloadControllers);
    _assignParsedNumbers<double>(
      payload: payload,
      controllers: _doublePayloadControllers,
      parser: double.tryParse,
    );
    _assignParsedNumbers<int>(
      payload: payload,
      controllers: _intPayloadControllers,
      parser: int.tryParse,
    );
    _assignNormalizedDates(payload, _datePayloadControllers);

    payload['quantity'] = _parseWithFallback<int>(
      quantityController.text,
      parser: int.tryParse,
      fallback: (payload['quantity'] as int?) ?? 1,
    );
    payload['unit_price_usd'] = _parseWithFallback<double>(
      unitAmountUsdController.text,
      parser: double.tryParse,
      fallback: (payload['unit_price_usd'] as num?)?.toDouble() ?? 0,
    );
  }

  void _assignNormalizedText(
    Map<String, dynamic> payload,
    Map<String, TextEditingController> controllers,
  ) {
    controllers.forEach((String key, TextEditingController controller) {
      payload[key] = _normalizedText(controller.text);
    });
  }

  void _assignNormalizedDates(
    Map<String, dynamic> payload,
    Map<String, TextEditingController> controllers,
  ) {
    controllers.forEach((String key, TextEditingController controller) {
      payload[key] = _normalizedDateText(controller.text);
    });
  }

  void _assignParsedNumbers<T>({
    required Map<String, dynamic> payload,
    required Map<String, TextEditingController> controllers,
    required T? Function(String) parser,
  }) {
    controllers.forEach((String key, TextEditingController controller) {
      payload[key] = _parseValue<T>(controller.text, parser);
    });
  }

  T _parseWithFallback<T>(
    String value, {
    required T? Function(String) parser,
    required T fallback,
  }) {
    return _parseValue<T>(value, parser) ?? fallback;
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
              !AssetFormController._requiredPayloadKeys.contains(key)),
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
      return id?.toString();
    }
    return null;
  }

  Future<void> _loadCategories({
    String? preferredCategoryId,
    String? preferredCategoryName,
  }) async {
    _setCategoryLoading(true);
    try {
      final List<CategoryModel> categories = await _assetFormProvider
          .getCategories();
      final Map<String, String> categoryIdsByName = _mapCategoryIdsByName(
        categories,
      );
      if (categoryIdsByName.isEmpty) {
        return;
      }

      _categoryIdByName
        ..clear()
        ..addAll(categoryIdsByName);
      categoryOptions
        ..clear()
        ..addAll(categoryIdsByName.keys);
      selectedCategory = _resolveSelectedCategory(
        preferredCategoryId: preferredCategoryId,
        preferredCategoryName: preferredCategoryName,
      );
    } on DioException catch (e) {
      log(
        'Failed to load categories: ${_extractErrorMessage(e)}',
        name: 'AssetFormController',
      );
    } catch (e) {
      log('Failed to load categories: $e', name: 'AssetFormController');
    } finally {
      _setCategoryLoading(false);
    }
  }

  void _setCategoryLoading(bool value) {
    isLoadingCategories = value;
    update();
  }

  Map<String, String> _mapCategoryIdsByName(List<CategoryModel> categories) {
    final Map<String, String> categoryIdsByName = <String, String>{};
    for (final CategoryModel category in categories) {
      final String name = category.name.trim();
      if (name.isEmpty || categoryIdsByName.containsKey(name)) {
        continue;
      }
      categoryIdsByName[name] = category.id;
    }
    return categoryIdsByName;
  }

  String _resolveSelectedCategory({
    String? preferredCategoryId,
    String? preferredCategoryName,
  }) {
    String? selectedName;
    if (preferredCategoryId != null && preferredCategoryId.isNotEmpty) {
      selectedName = _findCategoryNameById(preferredCategoryId);
    }

    final String? normalizedPreferredName = _normalizedText(
      preferredCategoryName ?? '',
    );
    if ((selectedName == null || selectedName.isEmpty) &&
        normalizedPreferredName != null) {
      selectedName = normalizedPreferredName;
      _ensureOption(selectedName, categoryOptions);
    }

    if (selectedName != null && selectedName.isNotEmpty) {
      if (preferredCategoryId != null && preferredCategoryId.isNotEmpty) {
        _categoryIdByName[selectedName] = preferredCategoryId;
      }
      return selectedName;
    }

    if (categoryOptions.contains(selectedCategory)) {
      return selectedCategory;
    }
    return categoryOptions.first;
  }

  String? _findCategoryNameById(String? categoryId) {
    if (categoryId == null || categoryId.isEmpty) {
      return null;
    }
    for (final MapEntry<String, String> entry in _categoryIdByName.entries) {
      if (entry.value == categoryId) {
        return entry.key;
      }
    }
    return null;
  }

  void _applyAssetValues(AssetModel asset) {
    final Map<TextEditingController, String> fields =
        <TextEditingController, String>{
          assetNameEnglishController: asset.nameEn,
          assetNameKhmerController: asset.nameKm ?? '',
          modelController: asset.model ?? '',
          referenceController: asset.reference ?? '',
          serialNumberController: asset.serialNumber ?? '',
          assetDetailController: asset.assetDetail ?? '',
          quantityController: asset.quantity.toString(),
          unitAmountUsdController: asset.unitPriceUsd.toString(),
          totalPriceKhrController: _toText(asset.totalPriceKhr),
          totalPriceUsdController: _toText(asset.totalPriceUsd),
          fundSourceController: asset.fundSource ?? '',
          depreciationRateController: _toText(asset.depreciationRatePercent),
          usefulLifeYearsController: _toText(asset.usefulLifeYears),
          purchaseDateController: _formatDate(asset.purchaseDate),
          depreciationDateController: _formatDate(asset.depreciationDate),
          warrantyMonthsController: _toText(asset.warrantyMonths),
          salvageValueUsdController: _toText(asset.salvageValueUsd),
          vendorController: asset.vendor?.name ?? '',
          approvedByController: asset.approvedByName ?? '',
          approvalNoteController: asset.approvalNote ?? '',
        };
    fields.forEach((TextEditingController controller, String value) {
      controller.text = value;
    });

    selectedSecondHand = asset.isSecondHand ? 'Yes' : 'No';
    selectedCategory = _sanitizeSelection(
      value: asset.category?.name,
      options: categoryOptions,
    );
    selectedDepartment = _sanitizeSelection(
      value: asset.department?.name,
      options: departmentOptions,
    );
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

  String _sanitizeSelection({
    required String? value,
    required List<String> options,
  }) {
    final String? normalized = _normalizedText(value ?? '');
    if (normalized == null) {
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

  String _toText(Object? value) => value?.toString() ?? '';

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
    return parsed?.toIso8601String() ?? raw;
  }

  T? _parseValue<T>(String value, T? Function(String) parser) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return parser(trimmed);
  }

  int? _tryParseInt(String value) => _parseValue<int>(value, int.tryParse);

  double? _tryParseDouble(String value) =>
      _parseValue<double>(value, double.tryParse);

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
    return AssetFormController._uuidPattern.hasMatch(trimmed) ||
        AssetFormController._numericIdPattern.hasMatch(trimmed);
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
}
