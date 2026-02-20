import 'package:asset/src/core/model/model_parsers.dart';

class UserSettingModel {
  const UserSettingModel({
    required this.userId,
    required this.notificationEnabled,
    required this.createdAt,
    required this.updatedAt,
  });

  final String userId;
  final bool notificationEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory UserSettingModel.fromJson(Map<String, dynamic> json) {
    return UserSettingModel(
      userId: ModelParsers.asString(json['user_id']),
      notificationEnabled: ModelParsers.asBool(json['notification_enabled']),
      createdAt: ModelParsers.requiredDateTime(json['created_at']),
      updatedAt: ModelParsers.requiredDateTime(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'user_id': userId,
      'notification_enabled': notificationEnabled,
      'created_at': ModelParsers.toIsoString(createdAt),
      'updated_at': ModelParsers.toIsoString(updatedAt),
    };
  }

  Map<String, dynamic> toBody() {
    return ModelParsers.toRequestBody(
      toJson(),
      includeId: true,
      extraExcludedKeys: const <String>['created_at', 'updated_at'],
    );
  }
}
