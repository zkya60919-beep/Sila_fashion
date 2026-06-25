import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_model.freezed.dart';
part 'cart_model.g.dart';

@freezed
class CartModel with _$CartModel {
  const factory CartModel({
    required String id,
    required String userId,
    required List<CartItem> items,
    @Default(0.0) double subtotal,
    @Default(0.0) double shippingFee,
    @Default(0.0) double tax,
    @Default(0.0) double discount,
    String? couponCode,
    @Default(0.0) double total,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _CartModel;

  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);
}

@freezed
class CartItem with _$CartItem {
  const factory CartItem({
    required String productId,
    required String productName,
    required String productImage,
    required double price,
    double? discountPrice,
    @Default(1) int quantity,
    required String size,
    required String color,
    @Default(true) bool inStock,
  }) = _CartItem;

  factory CartItem.fromJson(Map<String, dynamic> json) =>
      _$CartItemFromJson(json);
}
