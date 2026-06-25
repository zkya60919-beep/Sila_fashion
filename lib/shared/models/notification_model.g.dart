// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationModelImpl _$$NotificationModelImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationModelImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  image: json['image'] as String? ?? '',
  type: json['type'] as String? ?? 'general',
  isRead: json['isRead'] as bool? ?? false,
  data: json['data'] as Map<String, dynamic>? ?? const {},
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$NotificationModelImplToJson(
  _$NotificationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'body': instance.body,
  'image': instance.image,
  'type': instance.type,
  'isRead': instance.isRead,
  'data': instance.data,
  'createdAt': instance.createdAt.toIso8601String(),
};
