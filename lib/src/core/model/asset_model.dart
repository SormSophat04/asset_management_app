import 'package:asset/src/core/model/category_model.dart';
import 'package:asset/src/core/model/department_model.dart';
import 'package:asset/src/core/model/location_model.dart';
import 'package:asset/src/core/model/model_parsers.dart';
import 'package:asset/src/core/model/vendor_model.dart';

class AssetModel {
  const AssetModel({
    required this.id,
    required this.assetCode,
    required this.nameEn,
    this.nameKm,
    this.model,
    this.reference,
    this.serialNumber,
    required this.categoryId,
    this.departmentId,
    this.locationId,
    required this.status,
    required this.isSecondHand,
    this.assetDetail,
    required this.quantity,
    required this.unitPriceUsd,
    this.totalPriceUsd,
    this.totalPriceKhr,
    this.fundSource,
    this.depreciationRatePercent,
    this.depreciationDate,
    this.usefulLifeYears,
    this.salvageValueUsd,
    this.purchaseDate,
    this.warrantyMonths,
    this.vendorId,
    this.vendorName,
    this.approvedByName,
    this.approvalNote,
    this.qrCode,
    this.imageUrl,
    this.createdBy,
    this.updatedBy,
    required this.createdAt,
    required this.updatedAt,
    this.category,
    this.department,
    this.location,
    this.vendor,
  });

  final String id;
  final String assetCode;
  final String nameEn;
  final String? nameKm;
  final String? model;
  final String? reference;
  final String? serialNumber;
  final String categoryId;
  final String? departmentId;
  final String? locationId;
  final String status;
  final bool isSecondHand;
  final String? assetDetail;
  final int quantity;
  final double unitPriceUsd;
  final double? totalPriceUsd;
  final double? totalPriceKhr;
  final String? fundSource;
  final double? depreciationRatePercent;
  final DateTime? depreciationDate;
  final int? usefulLifeYears;
  final double? salvageValueUsd;
  final DateTime? purchaseDate;
  final int? warrantyMonths;
  final String? vendorId;
  final String? vendorName;
  final String? approvedByName;
  final String? approvalNote;
  final String? qrCode;
  final String? imageUrl;
  final String? createdBy;
  final String? updatedBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final CategoryModel? category;
  final DepartmentModel? department;
  final LocationModel? location;
  final VendorModel? vendor;

  factory AssetModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic>? categoryJson = _asMap(json['category']);
    final Map<String, dynamic>? departmentJson = _asMap(json['department']);
    final Map<String, dynamic>? locationJson = _asMap(json['location']);
    final Map<String, dynamic>? vendorJson = _asMap(json['vendor']);

    return AssetModel(
      id: ModelParsers.asString(json['id']),
      assetCode: ModelParsers.asString(json['asset_code']),
      nameEn: ModelParsers.asString(json['name_en']),
      nameKm: ModelParsers.nullableString(json['name_km']),
      model: ModelParsers.nullableString(json['model']),
      reference: ModelParsers.nullableString(json['reference']),
      serialNumber: ModelParsers.nullableString(json['serial_number']),
      categoryId: ModelParsers.asString(json['category_id']),
      departmentId: ModelParsers.nullableString(json['department_id']),
      locationId: ModelParsers.nullableString(json['location_id']),
      status: ModelParsers.asString(json['status']),
      isSecondHand: ModelParsers.asBool(json['is_second_hand']),
      assetDetail: ModelParsers.nullableString(json['asset_detail']),
      quantity: ModelParsers.asInt(json['quantity'], fallback: 1),
      unitPriceUsd: ModelParsers.asDouble(json['unit_price_usd']),
      totalPriceUsd: ModelParsers.nullableDouble(json['total_price_usd']),
      totalPriceKhr: ModelParsers.nullableDouble(json['total_price_khr']),
      fundSource: ModelParsers.nullableString(json['fund_source']),
      depreciationRatePercent: ModelParsers.nullableDouble(
        json['depreciation_rate_percent'],
      ),
      depreciationDate: ModelParsers.nullableDateTime(
        json['depreciation_date'],
      ),
      usefulLifeYears: ModelParsers.nullableInt(json['useful_life_years']),
      salvageValueUsd: ModelParsers.nullableDouble(json['salvage_value_usd']),
      purchaseDate: ModelParsers.nullableDateTime(json['purchase_date']),
      warrantyMonths: ModelParsers.nullableInt(json['warranty_months']),
      vendorId: ModelParsers.nullableString(json['vendor_id']),
      vendorName: ModelParsers.nullableString(json['vendor_name']),
      approvedByName: ModelParsers.nullableString(json['approved_by_name']),
      approvalNote: ModelParsers.nullableString(json['approval_note']),
      qrCode: ModelParsers.nullableString(json['qr_code']),
      imageUrl: ModelParsers.nullableString(json['image_url']),
      createdBy: ModelParsers.nullableString(json['created_by']),
      updatedBy: ModelParsers.nullableString(json['updated_by']),
      createdAt: ModelParsers.requiredDateTime(json['created_at']),
      updatedAt: ModelParsers.requiredDateTime(json['updated_at']),
      category: categoryJson == null
          ? null
          : CategoryModel.fromJson(categoryJson),
      department: departmentJson == null
          ? null
          : DepartmentModel.fromJson(departmentJson),
      location: locationJson == null
          ? null
          : LocationModel.fromJson(locationJson),
      vendor: vendorJson == null ? null : VendorModel.fromJson(vendorJson),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'asset_code': assetCode,
      'name_en': nameEn,
      'name_km': nameKm,
      'model': model,
      'reference': reference,
      'serial_number': serialNumber,
      'category_id': categoryId,
      'department_id': departmentId,
      'location_id': locationId,
      'category': category?.toJson(),
      'department': department?.toJson(),
      'location': location?.toJson(),
      'status': status,
      'is_second_hand': isSecondHand,
      'asset_detail': assetDetail,
      'quantity': quantity,
      'unit_price_usd': unitPriceUsd,
      'total_price_usd': totalPriceUsd,
      'total_price_khr': totalPriceKhr,
      'fund_source': fundSource,
      'depreciation_rate_percent': depreciationRatePercent,
      'depreciation_date': ModelParsers.nullableIsoString(depreciationDate),
      'useful_life_years': usefulLifeYears,
      'salvage_value_usd': salvageValueUsd,
      'purchase_date': ModelParsers.nullableIsoString(purchaseDate),
      'warranty_months': warrantyMonths,
      'vendor_id': vendorId,
      'vendor': vendor?.toJson(),
      'vendor_name': vendorName,
      'approved_by_name': approvedByName,
      'approval_note': approvalNote,
      'qr_code': qrCode,
      'image_url': imageUrl,
      'created_by': createdBy,
      'updated_by': updatedBy,
      'created_at': ModelParsers.toIsoString(createdAt),
      'updated_at': ModelParsers.toIsoString(updatedAt),
    };
  }

  Map<String, dynamic> toBody({
    bool includeId = false,
    bool includeAuditFields = false,
    bool includeRelations = false,
  }) {
    final List<String> excludedKeys = <String>[
      if (!includeAuditFields) ...<String>['created_at', 'updated_at'],
      if (!includeRelations)
        ...<String>['category', 'department', 'location', 'vendor'],
    ];

    return ModelParsers.toRequestBody(
      toJson(),
      includeId: includeId,
      extraExcludedKeys: excludedKeys,
    );
  }

  static Map<String, dynamic>? _asMap(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is Map) {
      return value.map(
        (dynamic key, dynamic val) => MapEntry(key.toString(), val),
      );
    }
    return null;
  }
}
