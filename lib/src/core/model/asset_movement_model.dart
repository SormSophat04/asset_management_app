import 'package:asset/src/core/model/asset_model.dart';
import 'package:asset/src/core/model/location_model.dart';
import 'package:asset/src/core/model/model_parsers.dart';
import 'package:asset/src/core/model/user_model.dart';

class AssetMovementModel {
  const AssetMovementModel({
    required this.id,
    required this.assetId,
    required this.asset,
    this.fromLocationId,
    this.fromLocation,
    this.toLocationId,
    this.toLocation,
    required this.requestedBy,
    this.requestedByUser,
    this.reviewedBy,
    this.reviewedByUser,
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
  final AssetModel? asset;
  final String? fromLocationId;
  final LocationModel? fromLocation;
  final String? toLocationId;
  final LocationModel? toLocation;
  final String requestedBy;
  final UserModel? requestedByUser;
  final String? reviewedBy;
  final UserModel? reviewedByUser;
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
      asset: AssetModel.fromJson(json['asset']),
      fromLocationId: ModelParsers.nullableString(json['from_location_id']),
      fromLocation: LocationModel.fromJson(json['from_location']),
      toLocationId: ModelParsers.nullableString(json['to_location_id']),
      toLocation: LocationModel.fromJson(json['to_location']),
      requestedBy: ModelParsers.asString(json['requested_by']),
      requestedByUser: UserModel.fromJson(json['requested_by_user']),
      reviewedBy: ModelParsers.nullableString(json['reviewed_by']),
      reviewedByUser: json['reviewed_by_user'] != null
          ? UserModel.fromJson(json['reviewed_by_user'])
          : null,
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
      'asset': asset?.toJson(),
      'from_location_id': fromLocationId,
      'from_location': fromLocation?.toJson(),
      'to_location_id': toLocationId,
      'to_location': toLocation?.toJson(),
      'requested_by': requestedBy,
      'requested_by_user': requestedByUser?.toJson(),
      'reviewed_by': reviewedBy,
      'reviewed_by_user': reviewedByUser?.toJson(),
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
