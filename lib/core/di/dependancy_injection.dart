import 'package:buy_me_a_coffee/paymob/data/repo/paymob_repo.dart';
import 'package:buy_me_a_coffee/paymob/logic/shoe_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../api/api_services.dart';
import '../api/dio_factory.dart';
import '../../features/auth/data/repos/auth_repo.dart';
import '../../features/auth/logic/login_cubit.dart';
import '../../features/auth/logic/signup_cubit.dart';
import '../../features/onboarding/logic/onboarding_cubit.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  // ============ DIO & API ============
  // Register Dio as singleton
  getIt.registerSingleton<Dio>(DioFactory.createDio());

  // Register ApiServices as lazySingleton
  getIt.registerLazySingleton<ApiServices>(() => ApiServices(getIt<Dio>()));

  // ============ REPOSITORIES ============
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(getIt<ApiServices>()),
  );

  // ============ CUBITS ============
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<AuthRepo>()));

  getIt.registerFactory<SignUpCubit>(() => SignUpCubit(getIt<AuthRepo>()));

  getIt.registerFactory<OnboardingCubit>(() => OnboardingCubit());

  getIt.registerLazySingleton<PaymobRepo>(() => PaymobRepo(getIt()));

  getIt.registerLazySingleton<ShoeCubit>(() => ShoeCubit(paymobRepo: getIt()));

  print('✅ GetIt setup complete');
}
