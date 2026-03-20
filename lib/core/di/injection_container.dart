import 'package:get_it/get_it.dart';
import 'package:code_frame/core/network/api_client.dart';
import 'package:code_frame/core/services/local_service.dart';
import 'package:code_frame/core/services/log_service.dart';
import 'package:code_frame/core/services/network_service.dart';
import 'package:code_frame/features/home/data/datasources/coupon_remote_datasource.dart';
import 'package:code_frame/features/home/data/repositories/coupon_repository_impl.dart';
import 'package:code_frame/features/home/domain/repositories/coupon_repository.dart';
import 'package:code_frame/features/home/domain/usecases/get_coupons_usecase.dart';
import 'package:code_frame/features/home/domain/usecases/redeem_coupon_usecase.dart';
import 'package:code_frame/features/home/presentation/bloc/home_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // Core Services - Register as singletons
  sl.registerLazySingleton<LocalService>(() => LocalService.instance);
  sl.registerLazySingleton<LogService>(() => LogService.instance);
  sl.registerLazySingleton<NetworkService>(() => NetworkService());
  sl.registerLazySingleton<ApiClient>(() => ApiClient.instance);

  // Home Feature
  // Data sources
  sl.registerLazySingleton<CouponRemoteDataSource>(
    () => CouponRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repositories
  sl.registerLazySingleton<CouponRepository>(
    () => CouponRepositoryImpl(remoteDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCouponsUseCase(repository: sl()));
  sl.registerLazySingleton(() => RedeemCouponUseCase(repository: sl()));

  // BLoC - Register as factory to get new instance each time
  sl.registerFactory(
    () => HomeBloc(
      getCouponsUseCase: sl(),
      redeemCouponUseCase: sl(),
    ),
  );
}
