import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String uid,
    required String fullName,
    required String email,
    @Default('') String profileImage,
    @Default('') String phoneNumber,
    @Default('') String address,
    @Default('') String city,
    @Default('') String country,
    @Default('') String zipCode,
    @Default(false) bool isAdmin,
    @Default(0) int loyaltyPoints,
    @Default('Bronze') String customerLevel,
    @Default('') String referralCode,
    @Default(0) int totalSpent,
    @Default(0) int totalOrders,
    @Default([]) List<String> savedAddresses,
    @Default(true) bool notificationsEnabled,
    @Default(true) bool emailNotifications,
    @Default(true) bool smsNotifications,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? lastLoginAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
