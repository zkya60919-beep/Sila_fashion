import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
class OrderModel with _$OrderModel {
  const factory OrderModel({
    required String id,
    required String userId,
    required List<OrderItem> items,
    required double subtotal,
    @Default(0.0) double shippingFee,
    @Default(0.0) double tax,
    @Default(0.0) double discount,
    required double total,
    @Default('Pending') String status,
    @Default('') String paymentMethod,
    @Default('') String paymentStatus,
    @Default('') String paymentId,
    required Address shippingAddress,
    String? trackingNumber,
    String? trackingUrl,
    String? notes,
    String? cancellationReason,
    DateTime? estimatedDelivery,
    DateTime? deliveredAt,
    DateTime? cancelledAt,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}

@freezed
class OrderItem with _$OrderItem {
  const factory OrderItem({
    required String productId,
    required String productName,
    required String productImage,
    required double price,
    @Default(1) int quantity,
    required String size,
    required String color,
    @Default(0.0) double discount,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) =>
      _$OrderItemFromJson(json);
}

@freezed
class Address with _$Address {
  const factory Address({
    required String id,
    required String fullName,
    required String phoneNumber,
    required String addressLine1,
    @Default('') String addressLine2,
    required String city,
    required String state,
    required String country,
    required String zipCode,
    @Default(false) bool isDefault,
    @Default('Home') String addressType,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);
}
