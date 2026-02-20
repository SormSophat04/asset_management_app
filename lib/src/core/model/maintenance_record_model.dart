import 'package:asset/src/core/model/model_parsers.dart';

class MaintenanceRecordModel {
  const MaintenanceRecordModel({
    required this.id,
    required this.assetId,
    required this.status,
    required this.title,
    this.description,
    this.vendorId,
    this.scheduledAt,
    this.startedAt,
    this.completedAt,
    this.costUsd,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String assetId;
  final String status;
  final String title;
  final String? description;
  final String? vendorId;
  final DateTime? scheduledAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final double? costUsd;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory MaintenanceRecordModel.fromJson(Map<String, dynamic> json) {
    return MaintenanceRecordModel(
      id: ModelParsers.asString(json['id']),
      assetId: ModelParsers.asString(json['asset_id']),
      status: ModelParsers.asString(json['status']),
      title: ModelParsers.asString(json['title']),
      description: ModelParsers.nullableString(json['description']),
      vendorId: ModelParsers.nullableString(json['vendor_id']),
      scheduledAt: ModelParsers.nullableDateTime(json['scheduled_at']),
      startedAt: ModelParsers.nullableDateTime(json['started_at']),
      completedAt: ModelParsers.nullableDateTime(json['completed_at']),
      costUsd: ModelParsers.nullableDouble(json['cost_usd']),
      createdBy: ModelParsers.nullableString(json['created_by']),
      createdAt: ModelParsers.requiredDateTime(json['created_at']),
      updatedAt: ModelParsers.requiredDateTime(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'asset_id': assetId,
      'status': status,
      'title': title,
      'description': description,
      'vendor_id': vendorId,
      'scheduled_at': ModelParsers.nullableIsoString(scheduledAt),
      'started_at': ModelParsers.nullableIsoString(startedAt),
      'completed_at': ModelParsers.nullableIsoString(completedAt),
      'cost_usd': costUsd,
      'created_by': createdBy,
      'created_at': ModelParsers.toIsoString(createdAt),
      'updated_at': ModelParsers.toIsoString(updatedAt),
    };
  }

  Map<String, dynamic> toBody({bool includeId = false}) {
    return ModelParsers.toRequestBody(
      toJson(),
      includeId: includeId,
      extraExcludedKeys: const <String>['created_at', 'updated_at'],
    );
  }
}
