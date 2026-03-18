import 'package:code_frame/features/home/domain/entities/coupon_entity.dart';

class CouponModel extends CouponEntity {
  const CouponModel({
    required super.id,
    required super.title,
    required super.description,
    required super.discount,
    required super.expiryDate,
    required super.isActive,
  });

  factory CouponModel.fromJson(Map<String, dynamic> json) {
    return CouponModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      discount: (json['discount'] as num).toDouble(),
      expiryDate: DateTime.parse(json['expiry_date'] as String),
      isActive: json['is_active'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'discount': discount,
      'expiry_date': expiryDate.toIso8601String(),
      'is_active': isActive,
    };
  }

  CouponModel copyWith({
    String? id,
    String? title,
    String? description,
    double? discount,
    DateTime? expiryDate,
    bool? isActive,
  }) {
    return CouponModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      discount: discount ?? this.discount,
      expiryDate: expiryDate ?? this.expiryDate,
      isActive: isActive ?? this.isActive,
    );
  }
}
