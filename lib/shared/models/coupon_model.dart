import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_model.freezed.dart';
part 'coupon_model.g.dart';

@freezed
class CouponModel with _$CouponModel {
  const factory CouponModel({
    required String id,
    required String code,
    required String description,
    @Default('percentage') String type,
    required double value,
    double? minimumPurchase,
    double? maximumDiscount,
    @Default(0) int usageCount,
    @Default(0) int usageLimit,
    @Default(0) int perUserLimit,
    @Default(true) bool isActive,
    @Default([]) List<String> applicableCategories,
    @Default([]) List<String> excludedProducts,
    required DateTime startDate,
    required DateTime endDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _CouponModel;

  factory CouponModel.fromJson(Map<String, dynamic> json) =>
      _$CouponModelFromJson(json);
}
