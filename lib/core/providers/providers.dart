import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:code_frame/core/network/api_client.dart';
import 'package:code_frame/core/services/local_service.dart';
import 'package:code_frame/core/services/log_service.dart';
import 'package:code_frame/core/services/network_service.dart';
import 'package:code_frame/features/home/repositories/coupon_repository.dart';
import 'package:code_frame/features/home/viewmodels/home_viewmodel.dart';
import 'package:code_frame/features/home/viewmodels/home_state.dart';

// Core Services Providers
final localServiceProvider = Provider<LocalService>((ref) {
  return LocalService.instance;
});

final logServiceProvider = Provider<LogService>((ref) {
  return LogService.instance;
});

final networkServiceProvider = Provider<NetworkService>((ref) {
  return NetworkService();
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient.instance;
});

// Repository Providers
final couponRepositoryProvider = Provider<CouponRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return CouponRepository(apiClient);
});

// ViewModel Providers
final homeViewModelProvider = StateNotifierProvider<HomeViewModel, HomeState>((ref) {
  final repository = ref.watch(couponRepositoryProvider);
  return HomeViewModel(repository);
});
