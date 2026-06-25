// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      uid: json['uid'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      profileImage: json['profileImage'] as String? ?? '',
      phoneNumber: json['phoneNumber'] as String? ?? '',
      address: json['address'] as String? ?? '',
      city: json['city'] as String? ?? '',
      country: json['country'] as String? ?? '',
      zipCode: json['zipCode'] as String? ?? '',
      isAdmin: json['isAdmin'] as bool? ?? false,
      loyaltyPoints: (json['loyaltyPoints'] as num?)?.toInt() ?? 0,
      customerLevel: json['customerLevel'] as String? ?? 'Bronze',
      referralCode: json['referralCode'] as String? ?? '',
      totalSpent: (json['totalSpent'] as num?)?.toInt() ?? 0,
      totalOrders: (json['totalOrders'] as num?)?.toInt() ?? 0,
      savedAddresses:
          (json['savedAddresses'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
      emailNotifications: json['emailNotifications'] as bool? ?? true,
      smsNotifications: json['smsNotifications'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      lastLoginAt: json['lastLoginAt'] == null
          ? null
          : DateTime.parse(json['lastLoginAt'] as String),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'fullName': instance.fullName,
      'email': instance.email,
      'profileImage': instance.profileImage,
      'phoneNumber': instance.phoneNumber,
      'address': instance.address,
      'city': instance.city,
      'country': instance.country,
      'zipCode': instance.zipCode,
      'isAdmin': instance.isAdmin,
      'loyaltyPoints': instance.loyaltyPoints,
      'customerLevel': instance.customerLevel,
      'referralCode': instance.referralCode,
      'totalSpent': instance.totalSpent,
      'totalOrders': instance.totalOrders,
      'savedAddresses': instance.savedAddresses,
      'notificationsEnabled': instance.notificationsEnabled,
      'emailNotifications': instance.emailNotifications,
      'smsNotifications': instance.smsNotifications,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'lastLoginAt': instance.lastLoginAt?.toIso8601String(),
    };
