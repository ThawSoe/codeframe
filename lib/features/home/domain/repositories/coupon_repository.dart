import 'package:dartz/dartz.dart';
import 'package:code_frame/core/errors/failures.dart';
import 'package:code_frame/features/home/domain/entities/coupon_entity.dart';

abstract class CouponRepository {
  Future<Either<Failure, List<CouponEntity>>> getCoupons();
  Future<Either<Failure, CouponEntity>> getCouponById(String id);
  Future<Either<Failure, void>> redeemCoupon(String id);
}
