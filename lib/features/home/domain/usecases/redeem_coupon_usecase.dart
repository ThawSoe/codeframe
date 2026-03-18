import 'package:dartz/dartz.dart';
import 'package:code_frame/core/errors/failures.dart';
import 'package:code_frame/features/home/domain/repositories/coupon_repository.dart';

class RedeemCouponUseCase {
  final CouponRepository repository;

  RedeemCouponUseCase({required this.repository});

  Future<Either<Failure, void>> call(String couponId) async {
    return await repository.redeemCoupon(couponId);
  }
}
