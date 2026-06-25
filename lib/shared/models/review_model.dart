import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_model.freezed.dart';
part 'review_model.g.dart';

@freezed
class ReviewModel with _$ReviewModel {
  const factory ReviewModel({
    required String id,
    required String productId,
    required String userId,
    required String userName,
    @Default('') String userImage,
    required double rating,
    required String comment,
    @Default([]) List<String> images,
    @Default(false) bool isVerifiedPurchase,
    @Default(0) int helpfulCount,
    @Default([]) List<String> helpfulByUsers,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ReviewModel;

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);
}
