import 'package:equatable/equatable.dart';
import 'package:code_frame/features/home/domain/entities/coupon_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<CouponEntity> coupons;

  const HomeLoaded(this.coupons);

  @override
  List<Object?> get props => [coupons];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}

class CouponRedeemSuccess extends HomeState {
  final String message;

  const CouponRedeemSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class CouponRedeemError extends HomeState {
  final String message;

  const CouponRedeemError(this.message);

  @override
  List<Object?> get props => [message];
}
