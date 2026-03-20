import 'package:equatable/equatable.dart';
import 'package:code_frame/features/home/models/coupon_model.dart';

class HomeState extends Equatable {
  final List<Coupon> coupons;
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;

  const HomeState({
    this.coupons = const [],
    this.isLoading = false,
    this.errorMessage,
    this.successMessage,
  });

  HomeState copyWith({
    List<Coupon>? coupons,
    bool? isLoading,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearSuccess = false,
  }) {
    return HomeState(
      coupons: coupons ?? this.coupons,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearSuccess ? null : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props => [coupons, isLoading, errorMessage, successMessage];
}
