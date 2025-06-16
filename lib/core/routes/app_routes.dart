import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:divido/features/auth/presentation/screen/forget_password_screen.dart';
import 'package:divido/features/auth/presentation/screen/login_screen.dart';
import 'package:divido/features/auth/presentation/screen/otp_screen.dart';
import 'package:divido/features/auth/presentation/screen/register_screen.dart';
import 'package:divido/features/auth/presentation/screen/reset_otp_screen.dart';
import 'package:divido/features/auth/presentation/screen/reset_password_screen.dart';
import 'package:divido/features/splash/presentation/screen/on_boarding_screen.dart';
import 'package:divido/features/splash/presentation/screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import '/core/env.dart';

import 'route_observer.dart';
import 'route_paths.dart';

GlobalKey<NavigatorState>? navigatorKey = GlobalKey<NavigatorState>();

final CustomGoRouterObserver customGoRouterObserver = CustomGoRouterObserver();

final routes = GoRouter(
  initialLocation: Routes.splashScreen,
  navigatorKey: navigatorKey,
  debugLogDiagnostics: true,
  observers: [
    if (isDevEnviroment()) ChuckerFlutter.navigatorObserver,
    // customGoRouterObserver,
    SentryNavigatorObserver(),
  ],
  routes: [
    GoRoute(
      path: Routes.splashScreen,
      builder: (context, state) {
        return SplashScreen();
      },
    ),
    GoRoute(
      path: Routes.onboardingScreen,
      builder: (context, state) {
        return OnBoardingScreen();
      },
    ),
    GoRoute(
      path: Routes.loginScreen,
      builder: (context, state) {
        return LoginScreen();
      },
    ),
    GoRoute(
      path: Routes.registerScreen,
      builder: (context, state) {
        return RegisterScreen();
      },
    ),
    GoRoute(
      path: Routes.forgetPassowrdScreen,
      builder: (context, state) {
        return ForgetPasswordScreen();
      },
    ),
    GoRoute(
      path: Routes.resetPasswordScreen,
      builder: (context, state) {
        return ResetPasswordScreen();
      },
    ),
    GoRoute(
      path: Routes.otpScreen,
      builder: (context, state) {
        return OtpScreen();
      },
    ),
    GoRoute(
      path: Routes.resetotpScreen,
      builder: (context, state) {
        return ResetOtpScreen();
      },
    ),

    // GoRoute(
    //   path: Routes.securityViolationScreen,
    //   builder: (context, state) {
    //     return const SecurityViolationScreen();
    //   },
    // ),
    // GoRoute(
    //   path: Routes.loginScreen,
    //   builder: (context, state) {
    //     return BlocProvider(
    //       create: (context) => LoginCubit(sl()),
    //       child: LoginScreen(),
    //     );
    //   },
    // ),
    // GoRoute(
    //   path: Routes.registerScreen,
    //   builder: (context, state) {
    //     return BlocProvider(
    //       create: (context) => sl<RegisterCubit>(),
    //       child: RegisterBaseScreen(),
    //     );
    //   },
    // ),
    //
    // GoRoute(
    //   path: Routes.forgetPasswordScreen,
    //   builder: (context, state) {
    //     return ForgetPasswordScreen();
    //   },
    // ),
    // GoRoute(
    //   path: Routes.resetPasswordScreen,
    //   builder: (context, state) {
    //     return ResetPasswordScreen();
    //   },
    // ),
    //
    // GoRoute(
    //   path: Routes.otpScreen,
    //   builder: (context, state) {
    //     return BlocProvider(
    //       create: (context) => sl<OtpCubit>(),
    //       child: OtpScreen(
    //         sendOtpArgs: state.extra as SendOtpArgs,
    //       ),
    //     );
    //   },
    // ),
    // GoRoute(
    //   path: Routes.mainScreen,
    //   builder: (context, state) {
    //     return BlocProvider(
    //       create: (context) => sl<MainCubit>(),
    //       child: AppLayout(),
    //     );
    //   },
    // ),
  ],
);
