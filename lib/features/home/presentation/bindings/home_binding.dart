import 'package:get/get.dart';
import 'package:code_frame/core/network/api_client.dart';
import 'package:code_frame/features/home/data/datasources/coupon_remote_datasource.dart';
import 'package:code_frame/features/home/data/repositories/coupon_repository_impl.dart';
import 'package:code_frame/features/home/domain/repositories/coupon_repository.dart';
import 'package:code_frame/features/home/domain/usecases/get_coupons_usecase.dart';
import 'package:code_frame/features/home/domain/usecases/redeem_coupon_usecase.dart';
import 'package:code_frame/features/home/presentation/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CouponRemoteDataSource>(
      () => CouponRemoteDataSourceImpl(apiClient: Get.find<ApiClient>()),
    );

    Get.lazyPut<CouponRepository>(
      () => CouponRepositoryImpl(
        remoteDataSource: Get.find<CouponRemoteDataSource>(),
      ),
    );

    Get.lazyPut(
      () => GetCouponsUseCase(repository: Get.find<CouponRepository>()),
    );

    Get.lazyPut(
      () => RedeemCouponUseCase(repository: Get.find<CouponRepository>()),
    );

    Get.lazyPut(
      () => HomeController(
        getCouponsUseCase: Get.find<GetCouponsUseCase>(),
        redeemCouponUseCase: Get.find<RedeemCouponUseCase>(),
      ),
    );
  }
}
