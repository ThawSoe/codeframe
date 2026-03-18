import 'package:dartz/dartz.dart';
import 'package:code_frame/core/errors/failures.dart';
import 'package:code_frame/features/home/domain/entities/coupon_entity.dart';
import 'package:code_frame/features/home/domain/repositories/coupon_repository.dart';

class GetCouponsUseCase {
  final CouponRepository repository;

  GetCouponsUseCase({required this.repository});

  Future<Either<Failure, List<CouponEntity>>> call() async {
    return await repository.getCoupons();
  }
}
