// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductModelImpl _$$ProductModelImplFromJson(
  Map<String, dynamic> json,
) => _$ProductModelImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  brand: json['brand'] as String,
  category: json['category'] as String,
  price: (json['price'] as num).toDouble(),
  discountPrice: (json['discountPrice'] as num?)?.toDouble(),
  stockQuantity: (json['stockQuantity'] as num?)?.toInt() ?? 0,
  images:
      (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  sizes:
      (json['sizes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
  reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
  soldCount: (json['soldCount'] as num?)?.toInt() ?? 0,
  isActive: json['isActive'] as bool? ?? true,
  isFeatured: json['isFeatured'] as bool? ?? false,
  isNewArrival: json['isNewArrival'] as bool? ?? false,
  isBestSeller: json['isBestSeller'] as bool? ?? false,
  isFlashSale: json['isFlashSale'] as bool? ?? false,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  searchKeywords:
      (json['searchKeywords'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  flashSaleEndDate: json['flashSaleEndDate'] == null
      ? null
      : DateTime.parse(json['flashSaleEndDate'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$ProductModelImplToJson(_$ProductModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'brand': instance.brand,
      'category': instance.category,
      'price': instance.price,
      'discountPrice': instance.discountPrice,
      'stockQuantity': instance.stockQuantity,
      'images': instance.images,
      'sizes': instance.sizes,
      'colors': instance.colors,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'soldCount': instance.soldCount,
      'isActive': instance.isActive,
      'isFeatured': instance.isFeatured,
      'isNewArrival': instance.isNewArrival,
      'isBestSeller': instance.isBestSeller,
      'isFlashSale': instance.isFlashSale,
      'tags': instance.tags,
      'searchKeywords': instance.searchKeywords,
      'flashSaleEndDate': instance.flashSaleEndDate?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
