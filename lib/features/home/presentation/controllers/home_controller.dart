import 'package:get/get.dart';
import 'package:code_frame/core/errors/failures.dart';
import 'package:code_frame/core/localization/localization_keys.dart';
import 'package:code_frame/features/home/domain/entities/coupon_entity.dart';
import 'package:code_frame/features/home/domain/usecases/get_coupons_usecase.dart';
import 'package:code_frame/features/home/domain/usecases/redeem_coupon_usecase.dart';

class HomeController extends GetxController {
  final GetCouponsUseCase getCouponsUseCase;
  final RedeemCouponUseCase redeemCouponUseCase;

  HomeController({
    required this.getCouponsUseCase,
    required this.redeemCouponUseCase,
  });

  final RxList<CouponEntity> coupons = <CouponEntity>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool hasError = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCoupons();
  }

  Future<void> fetchCoupons() async {
    isLoading.value = true;
    hasError.value = false;
    errorMessage.value = '';

    final result = await getCouponsUseCase();

    result.fold(
      (failure) {
        hasError.value = true;
        errorMessage.value = _mapFailureToMessage(failure);
        isLoading.value = false;
      },
      (couponList) {
        coupons.value = couponList;
        isLoading.value = false;
      },
    );
  }

  Future<void> redeemCoupon(String couponId) async {
    isLoading.value = true;

    final result = await redeemCouponUseCase(couponId);

    result.fold(
      (failure) {
        isLoading.value = false;
        Get.snackbar(
          Localization.error,
          _mapFailureToMessage(failure),
          snackPosition: SnackPosition.BOTTOM,
        );
      },
      (_) {
        isLoading.value = false;
        Get.snackbar(
          Localization.success,
          Localization.couponRedeemed,
          snackPosition: SnackPosition.BOTTOM,
        );
        fetchCoupons();
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    // Failures now contain user-friendly messages from ErrorMessages class
    // Just return the message directly
    return failure.message;
  }

  void retry() {
    fetchCoupons();
  }
}
