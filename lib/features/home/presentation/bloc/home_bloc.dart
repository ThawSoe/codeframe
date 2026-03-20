import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:code_frame/core/errors/failures.dart';
import 'package:code_frame/features/home/domain/usecases/get_coupons_usecase.dart';
import 'package:code_frame/features/home/domain/usecases/redeem_coupon_usecase.dart';
import 'package:code_frame/features/home/presentation/bloc/home_event.dart';
import 'package:code_frame/features/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetCouponsUseCase getCouponsUseCase;
  final RedeemCouponUseCase redeemCouponUseCase;

  HomeBloc({
    required this.getCouponsUseCase,
    required this.redeemCouponUseCase,
  }) : super(const HomeInitial()) {
    on<FetchCouponsEvent>(_onFetchCoupons);
    on<RedeemCouponEvent>(_onRedeemCoupon);
    on<RetryFetchCouponsEvent>(_onRetryFetchCoupons);
  }

  Future<void> _onFetchCoupons(
    FetchCouponsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());

    final result = await getCouponsUseCase();

    result.fold(
      (failure) => emit(HomeError(_mapFailureToMessage(failure))),
      (coupons) => emit(HomeLoaded(coupons)),
    );
  }

  Future<void> _onRedeemCoupon(
    RedeemCouponEvent event,
    Emitter<HomeState> emit,
  ) async {
    final result = await redeemCouponUseCase(event.couponId);

    result.fold(
      (failure) => emit(CouponRedeemError(_mapFailureToMessage(failure))),
      (_) => emit(const CouponRedeemSuccess('Coupon redeemed successfully')),
    );
  }

  Future<void> _onRetryFetchCoupons(
    RetryFetchCouponsEvent event,
    Emitter<HomeState> emit,
  ) async {
    add(const FetchCouponsEvent());
  }

  String _mapFailureToMessage(Failure failure) {
    return failure.message;
  }
}
