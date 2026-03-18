import 'package:dartz/dartz.dart';
import 'package:code_frame/core/errors/exceptions.dart';
import 'package:code_frame/core/errors/failures.dart';
import 'package:code_frame/features/home/data/datasources/coupon_remote_datasource.dart';
import 'package:code_frame/features/home/domain/entities/coupon_entity.dart';
import 'package:code_frame/features/home/domain/repositories/coupon_repository.dart';

class CouponRepositoryImpl implements CouponRepository {
  final CouponRemoteDataSource remoteDataSource;

  CouponRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<CouponEntity>>> getCoupons() async {
    try {
      final coupons = await remoteDataSource.getCoupons();
      return Right(coupons);
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on UnauthorizedException catch (e) {
      return Left(
        UnauthorizedFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on ValidationException catch (e) {
      return Left(
        ValidationFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
          errors: e.errors,
        ),
      );
    } on NotFoundException catch (e) {
      return Left(
        NotFoundFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on ForbiddenException catch (e) {
      return Left(
        ForbiddenFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on BadRequestException catch (e) {
      return Left(
        BadRequestFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, CouponEntity>> getCouponById(String id) async {
    try {
      final coupon = await remoteDataSource.getCouponById(id);
      return Right(coupon);
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on UnauthorizedException catch (e) {
      return Left(
        UnauthorizedFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on ValidationException catch (e) {
      return Left(
        ValidationFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
          errors: e.errors,
        ),
      );
    } on NotFoundException catch (e) {
      return Left(
        NotFoundFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on ForbiddenException catch (e) {
      return Left(
        ForbiddenFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on BadRequestException catch (e) {
      return Left(
        BadRequestFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> redeemCoupon(String id) async {
    try {
      await remoteDataSource.redeemCoupon(id);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on UnauthorizedException catch (e) {
      return Left(
        UnauthorizedFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on ValidationException catch (e) {
      return Left(
        ValidationFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
          errors: e.errors,
        ),
      );
    } on NotFoundException catch (e) {
      return Left(
        NotFoundFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on ForbiddenException catch (e) {
      return Left(
        ForbiddenFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } on BadRequestException catch (e) {
      return Left(
        BadRequestFailure(
          message: e.message,
          statusCode: e.apiError?.statusCode,
          errorCode: e.apiError?.errorCode,
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
