import 'package:asset/src/core/model/model_parsers.dart';

class AssetAssignmentModel {
  const AssetAssignmentModel({
    required this.id,
    required this.assetId,
    this.assignedTo,
    this.departmentId,
    this.locationId,
    this.assignedBy,
    required this.assignedAt,
    this.returnedAt,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String assetId;
  final String? assignedTo;
  final String? departmentId;
  final String? locationId;
  final String? assignedBy;
  final DateTime assignedAt;
  final DateTime? returnedAt;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory AssetAssignmentModel.fromJson(Map<String, dynamic> json) {
    return AssetAssignmentModel(
      id: ModelParsers.asString(json['id']),
      assetId: ModelParsers.asString(json['asset_id']),
      assignedTo: ModelParsers.nullableString(json['assigned_to']),
      departmentId: ModelParsers.nullableString(json['department_id']),
      locationId: ModelParsers.nullableString(json['location_id']),
      assignedBy: ModelParsers.nullableString(json['assigned_by']),
      assignedAt: ModelParsers.requiredDateTime(json['assigned_at']),
      returnedAt: ModelParsers.nullableDateTime(json['returned_at']),
      note: ModelParsers.nullableString(json['note']),
      createdAt: ModelParsers.requiredDateTime(json['created_at']),
      updatedAt: ModelParsers.requiredDateTime(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'asset_id': assetId,
      'assigned_to': assignedTo,
      'department_id': departmentId,
      'location_id': locationId,
      'assigned_by': assignedBy,
      'assigned_at': ModelParsers.toIsoString(assignedAt),
      'returned_at': ModelParsers.nullableIsoString(returnedAt),
      'note': note,
      'created_at': ModelParsers.toIsoString(createdAt),
      'updated_at': ModelParsers.toIsoString(updatedAt),
    };
  }

  Map<String, dynamic> toBody({bool includeId = false}) {
    return ModelParsers.toRequestBody(toJson(), includeId: includeId);
  }
}
