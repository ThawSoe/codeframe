import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:code_frame/core/di/injection_container.dart';
import 'package:code_frame/core/localization/localization_keys.dart';
import 'package:code_frame/core/widgets/core_scaffold.dart';
import 'package:code_frame/features/home/presentation/bloc/home_bloc.dart';
import 'package:code_frame/features/home/presentation/bloc/home_event.dart';
import 'package:code_frame/features/home/presentation/bloc/home_state.dart';
import 'package:code_frame/features/home/presentation/widgets/coupon_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeBloc>()..add(const FetchCouponsEvent()),
      child: CoreScaffold(
        title: Localization.home,
        showBackButton: false,
        body: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {
            if (state is CouponRedeemSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
              context.read<HomeBloc>().add(const FetchCouponsEvent());
            } else if (state is CouponRedeemError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HomeError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<HomeBloc>().add(
                          const RetryFetchCouponsEvent(),
                        );
                      },
                      icon: const Icon(Icons.refresh),
                      label: Text(Localization.retry),
                    ),
                  ],
                ),
              );
            }

            if (state is HomeLoaded) {
              if (state.coupons.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inbox_outlined,
                        size: 64,
                        color: Colors.grey[400],
                      ),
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
                onRefresh: () async {
                  context.read<HomeBloc>().add(const FetchCouponsEvent());
                },
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.coupons.length,
                  itemBuilder: (context, index) {
                    final coupon = state.coupons[index];
                    return CouponCard(
                      coupon: coupon,
                      onRedeem: () {
                        context.read<HomeBloc>().add(
                          RedeemCouponEvent(coupon.id),
                        );
                      },
                    );
                  },
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
