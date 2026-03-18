import 'package:equatable/equatable.dart';

class CouponEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final double discount;
  final DateTime expiryDate;
  final bool isActive;

  const CouponEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.discount,
    required this.expiryDate,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, title, description, discount, expiryDate, isActive];
}
