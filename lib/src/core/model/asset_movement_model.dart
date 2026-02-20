import 'package:asset/src/core/model/model_parsers.dart';

class AssetMovementModel {
  const AssetMovementModel({
    required this.id,
    required this.assetId,
    this.fromLocationId,
    this.toLocationId,
    required this.requestedBy,
    this.reviewedBy,
    required this.status,
    this.requestNote,
    this.rejectionReason,
    required this.requestedAt,
    this.reviewedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String assetId;
  final String? fromLocationId;
  final String? toLocationId;
  final String requestedBy;
  final String? reviewedBy;
  final String status;
  final String? requestNote;
  final String? rejectionReason;
  final DateTime requestedAt;
  final DateTime? reviewedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory AssetMovementModel.fromJson(Map<String, dynamic> json) {
    return AssetMovementModel(
      id: ModelParsers.asString(json['id']),
      assetId: ModelParsers.asString(json['asset_id']),
      fromLocationId: ModelParsers.nullableString(json['from_location_id']),
      toLocationId: ModelParsers.nullableString(json['to_location_id']),
      requestedBy: ModelParsers.asString(json['requested_by']),
      reviewedBy: ModelParsers.nullableString(json['reviewed_by']),
      status: ModelParsers.asString(json['status']),
      requestNote: ModelParsers.nullableString(json['request_note']),
      rejectionReason: ModelParsers.nullableString(json['rejection_reason']),
      requestedAt: ModelParsers.requiredDateTime(json['requested_at']),
      reviewedAt: ModelParsers.nullableDateTime(json['reviewed_at']),
      createdAt: ModelParsers.requiredDateTime(json['created_at']),
      updatedAt: ModelParsers.requiredDateTime(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'asset_id': assetId,
      'from_location_id': fromLocationId,
      'to_location_id': toLocationId,
      'requested_by': requestedBy,
      'reviewed_by': reviewedBy,
      'status': status,
      'request_note': requestNote,
      'rejection_reason': rejectionReason,
      'requested_at': ModelParsers.toIsoString(requestedAt),
      'reviewed_at': ModelParsers.nullableIsoString(reviewedAt),
      'created_at': ModelParsers.toIsoString(createdAt),
      'updated_at': ModelParsers.toIsoString(updatedAt),
    };
  }

  Map<String, dynamic> toBody({bool includeId = false}) {
    return ModelParsers.toRequestBody(toJson(), includeId: includeId);
  }
}
