import 'package:asset/src/core/model/model_parsers.dart';

class LocationModel {
  const LocationModel({
    required this.id,
    required this.name,
    this.address,
    this.latitude,
    this.longitude,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String? address;
  final double? latitude;
  final double? longitude;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: ModelParsers.asString(json['id']),
      name: ModelParsers.asString(json['name']),
      address: ModelParsers.nullableString(json['address']),
      latitude: ModelParsers.nullableDouble(json['latitude']),
      longitude: ModelParsers.nullableDouble(json['longitude']),
      createdAt: ModelParsers.requiredDateTime(json['created_at']),
      updatedAt: ModelParsers.requiredDateTime(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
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
