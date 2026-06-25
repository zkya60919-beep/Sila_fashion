import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required String id,
    required String name,
    required String description,
    required String brand,
    required String category,
    required double price,
    double? discountPrice,
    @Default(0) int stockQuantity,
    @Default([]) List<String> images,
    @Default([]) List<String> sizes,
    @Default([]) List<String> colors,
    @Default(0.0) double rating,
    @Default(0) int reviewCount,
    @Default(0) int soldCount,
    @Default(true) bool isActive,
    @Default(false) bool isFeatured,
    @Default(false) bool isNewArrival,
    @Default(false) bool isBestSeller,
    @Default(false) bool isFlashSale,
    @Default([]) List<String> tags,
    @Default([]) List<String> searchKeywords,
    DateTime? flashSaleEndDate,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}
