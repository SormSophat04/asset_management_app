import 'package:asset/src/core/model/model_parsers.dart';

class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.userId,
    required this.notificationType,
    required this.title,
    required this.message,
    this.relatedTable,
    this.relatedId,
    required this.isRead,
    this.readAt,
    required this.createdAt,
  });

  final String id;
  final String userId;
  final String notificationType;
  final String title;
  final String message;
  final String? relatedTable;
  final String? relatedId;
  final bool isRead;
  final DateTime? readAt;
  final DateTime createdAt;

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: ModelParsers.asString(json['id']),
      userId: ModelParsers.asString(json['user_id']),
      notificationType: ModelParsers.asString(json['type']),
      title: ModelParsers.asString(json['title']),
      message: ModelParsers.asString(json['message']),
      relatedTable: ModelParsers.nullableString(json['related_table']),
      relatedId: ModelParsers.nullableString(json['related_id']),
      isRead: ModelParsers.asBool(json['is_read']),
      readAt: ModelParsers.nullableDateTime(json['read_at']),
      createdAt: ModelParsers.requiredDateTime(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'user_id': userId,
      'type': notificationType,
      'title': title,
      'message': message,
      'related_table': relatedTable,
      'related_id': relatedId,
      'is_read': isRead,
      'read_at': ModelParsers.nullableIsoString(readAt),
      'created_at': ModelParsers.toIsoString(createdAt),
    };
  }

  Map<String, dynamic> toBody({bool includeId = false}) {
    return ModelParsers.toRequestBody(
      toJson(),
      includeId: includeId,
      extraExcludedKeys: const <String>['created_at'],
    );
  }
}
