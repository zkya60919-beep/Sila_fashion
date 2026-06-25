import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist_model.freezed.dart';
part 'wishlist_model.g.dart';

@freezed
class WishlistModel with _$WishlistModel {
  const factory WishlistModel({
    required String id,
    required String userId,
    required List<WishlistItem> items,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _WishlistModel;

  factory WishlistModel.fromJson(Map<String, dynamic> json) =>
      _$WishlistModelFromJson(json);
}

@freezed
class WishlistItem with _$WishlistItem {
  const factory WishlistItem({
    required String productId,
    required String productName,
    required String productImage,
    required double price,
    double? discountPrice,
    @Default(true) bool inStock,
    DateTime? addedAt,
  }) = _WishlistItem;

  factory WishlistItem.fromJson(Map<String, dynamic> json) =>
      _$WishlistItemFromJson(json);
}
