import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:code_frame/core/localization/localization_keys.dart';
import 'package:code_frame/core/providers/providers.dart';
import 'package:code_frame/core/widgets/core_scaffold.dart';
import 'package:code_frame/features/home/widgets/coupon_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeViewModelProvider);
    final homeViewModel = ref.read(homeViewModelProvider.notifier);

    ref.listen(homeViewModelProvider, (previous, next) {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
        homeViewModel.clearMessages();
      } else if (next.successMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.successMessage!),
            backgroundColor: Colors.green,
          ),
        );
        homeViewModel.clearMessages();
      }
    });

    return CoreScaffold(
      title: Localization.home,
      showBackButton: false,
      body: _buildBody(context, homeState, homeViewModel),
    );
  }

  Widget _buildBody(BuildContext context, homeState, homeViewModel) {
    if (homeState.isLoading && homeState.coupons.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (homeState.errorMessage != null && homeState.coupons.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
            const SizedBox(height: 16),
            Text(
              homeState.errorMessage!,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => homeViewModel.fetchCoupons(),
              icon: const Icon(Icons.refresh),
              label: Text(Localization.retry),
            ),
          ],
        ),
      );
    }

    if (homeState.coupons.isEmpty) {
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
      onRefresh: () => homeViewModel.fetchCoupons(),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: homeState.coupons.length,
        itemBuilder: (context, index) {
          final coupon = homeState.coupons[index];
          return CouponCard(
            coupon: coupon,
            onRedeem: () => homeViewModel.redeemCoupon(coupon.id),
          );
        },
      ),
    );
  }
}
