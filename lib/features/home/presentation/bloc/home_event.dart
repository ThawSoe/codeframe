import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class FetchCouponsEvent extends HomeEvent {
  const FetchCouponsEvent();
}

class RedeemCouponEvent extends HomeEvent {
  final String couponId;

  const RedeemCouponEvent(this.couponId);

  @override
  List<Object?> get props => [couponId];
}

class RetryFetchCouponsEvent extends HomeEvent {
  const RetryFetchCouponsEvent();
}
