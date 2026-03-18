import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:code_frame/core/localization/localization_keys.dart';
import 'package:code_frame/core/widgets/core_scaffold.dart';
import 'package:code_frame/features/home/presentation/controllers/home_controller.dart';
import 'package:code_frame/features/home/presentation/widgets/coupon_card.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CoreScaffold(
      title: Localization.home,
      showBackButton: false,
      body: Obx(() {
        if (controller.isLoading.value && controller.coupons.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.hasError.value && controller.coupons.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                const SizedBox(height: 16),
                Text(
                  controller.errorMessage.value,
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: controller.retry,
                  icon: const Icon(Icons.refresh),
                  label: Text(Localization.retry),
                ),
              ],
            ),
          );
        }

        if (controller.coupons.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  Localization.noData,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchCoupons,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.coupons.length,
            itemBuilder: (context, index) {
              final coupon = controller.coupons[index];
              return CouponCard(
                coupon: coupon,
                onRedeem: () => controller.redeemCoupon(coupon.id),
              );
            },
          ),
        );
      }),
    );
  }
}
