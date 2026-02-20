import 'package:asset/src/core/model/model_parsers.dart';

class VendorModel {
  const VendorModel({
    required this.id,
    required this.name,
    this.phone,
    this.email,
    this.address,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String? phone;
  final String? email;
  final String? address;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      id: ModelParsers.asString(json['id']),
      name: ModelParsers.asString(json['name']),
      phone: ModelParsers.nullableString(json['phone']),
      email: ModelParsers.nullableString(json['email']),
      address: ModelParsers.nullableString(json['address']),
      createdAt: ModelParsers.requiredDateTime(json['created_at']),
      updatedAt: ModelParsers.requiredDateTime(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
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
