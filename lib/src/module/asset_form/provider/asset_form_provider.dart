import 'dart:developer';

import 'package:asset/src/core/model/category_model.dart';
import 'package:asset/src/core/provider/api_provider.dart';

class AssetFormProvider {
  static const Set<String> _allowedColumns = <String>{
    'asset_code',
    'name_en',
    'name_km',
    'model',
    'reference',
    'serial_number',
    'category_id',
    'department_id',
    'location_id',
    'status',
    'is_second_hand',
    'asset_detail',
    'quantity',
    'unit_price_usd',
    'total_price_khr',
    'fund_source',
    'depreciation_rate_percent',
    'depreciation_date',
    'useful_life_years',
    'salvage_value_usd',
    'purchase_date',
    'warranty_months',
    'vendor_id',
    'approved_by_name',
    'approval_note',
    'qr_code',
    'image_url',
    'created_by',
    'updated_by',
  };

  final ApiProvider _apiProvider = ApiProvider();

  Future<List<CategoryModel>> getCategories() async {
    final response = await _apiProvider.get('categories');
    final dynamic data = response.data;

    if (data is! List) {
      return <CategoryModel>[];
    }

    return data
        .map<Map<String, dynamic>?>((dynamic item) => _asStringKeyMap(item))
        .whereType<Map<String, dynamic>>()
        .map<CategoryModel>(CategoryModel.fromJson)
        .toList();
  }

  Future<void> createAsset(Map<String, dynamic> data) async {
    final Map<String, dynamic> payload = _sanitizePayload(data);
    log(
      'Create asset payload keys: ${payload.keys.toList()}',
      name: 'AssetFormProvider',
    );
    await _apiProvider.post('assets', body: payload);
  }

  Future<void> updateAsset(String id, Map<String, dynamic> data) async {
    final Map<String, dynamic> payload = _sanitizePayload(data);
    log(
      'Update asset payload keys: ${payload.keys.toList()}',
      name: 'AssetFormProvider',
    );
    await _apiProvider.put('assets/$id', body: payload);
  }

  Map<String, dynamic> _sanitizePayload(Map<String, dynamic> data) {
    final Map<String, dynamic> payload = <String, dynamic>{};
    data.forEach((String key, dynamic value) {
      if (_allowedColumns.contains(key) && value != null) {
        payload[key] = value;
      }
    });
    return payload;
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
}
