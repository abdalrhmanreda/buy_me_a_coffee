import 'package:buy_me_a_coffee/paymob/ui/screens/paymob_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'config/routes/route_names.dart';
import 'config/themes/app_theme.dart';
import 'core/di/dependancy_injection.dart';
import 'features/auth/logic/login_cubit.dart';
import 'features/auth/logic/signup_cubit.dart';
import 'features/auth/ui/screens/login_screen.dart';
import 'features/auth/ui/screens/signup_screen.dart';
import 'features/home/ui/screens/home_screen.dart';
import 'features/onboarding/logic/onboarding_cubit.dart';
import 'features/onboarding/ui/screens/onboarding_screen.dart';
import 'features/splash/ui/screens/splash_screen.dart';

class BuyACoffeApp extends StatelessWidget {
  const BuyACoffeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt<LoginCubit>()),
            BlocProvider(create: (context) => getIt<SignUpCubit>()),
            BlocProvider(create: (context) => getIt<OnboardingCubit>()),
          ],
          child: MaterialApp(
            title: 'Buy a Coffe',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.light,
            debugShowCheckedModeBanner: false,
            home: const PaymobScreen(),
            onGenerateRoute: (settings) => _onGenerateRoute(settings),
          ),
        );
      },
    );
  }

  Route? _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
      case RouteNames.onboarding:
        return MaterialPageRoute(
          builder: (_) => const OnboardingScreen(),
          settings: settings,
        );
      case RouteNames.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      case RouteNames.signup:
        return MaterialPageRoute(
          builder: (_) => const SignUpScreen(),
          settings: settings,
        );
      case RouteNames.home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
    }
  }
}
