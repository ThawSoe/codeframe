import 'package:equatable/equatable.dart';

class Coupon extends Equatable {
  final String id;
  final String title;
  final String description;
  final double discount;
  final DateTime expiryDate;
  final bool isActive;

  const Coupon({
    required this.id,
    required this.title,
    required this.description,
    required this.discount,
    required this.expiryDate,
    required this.isActive,
  });

  factory Coupon.fromJson(Map<String, dynamic> json) {
    return Coupon(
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

  @override
  List<Object?> get props => [id, title, description, discount, expiryDate, isActive];
}
