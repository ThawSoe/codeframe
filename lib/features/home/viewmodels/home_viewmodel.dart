import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:code_frame/core/errors/exceptions.dart';
import 'package:code_frame/features/home/repositories/coupon_repository.dart';
import 'package:code_frame/features/home/viewmodels/home_state.dart';

class HomeViewModel extends StateNotifier<HomeState> {
  final CouponRepository _repository;

  HomeViewModel(this._repository) : super(const HomeState()) {
    fetchCoupons();
  }

  Future<void> fetchCoupons() async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final coupons = await _repository.getCoupons();
      state = state.copyWith(coupons: coupons, isLoading: false);
    } on ServerException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
    } on NetworkException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'An unexpected error occurred',
      );
    }
  }

  Future<void> redeemCoupon(String couponId) async {
    try {
      await _repository.redeemCoupon(couponId);
      state = state.copyWith(
        successMessage: 'Coupon redeemed successfully',
        clearError: true,
      );
      await fetchCoupons();
    } on ServerException catch (e) {
      state = state.copyWith(errorMessage: e.message, clearSuccess: true);
    } on NetworkException catch (e) {
      state = state.copyWith(errorMessage: e.message, clearSuccess: true);
    } catch (e) {
      state = state.copyWith(
        errorMessage: 'Failed to redeem coupon',
        clearSuccess: true,
      );
    }
  }

  void clearMessages() {
    state = state.copyWith(clearError: true, clearSuccess: true);
  }
}
