import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:divido/features/auth/presentation/screen/forget_password_screen.dart';
import 'package:divido/features/auth/presentation/screen/login_screen.dart';
import 'package:divido/features/auth/presentation/screen/otp_screen.dart';
import 'package:divido/features/auth/presentation/screen/register_screen.dart';
import 'package:divido/features/contact_support/presentation/screens/chat_with_support_screen.dart';
import 'package:divido/features/home/presentation/screens/main_navigation_screen.dart';
import 'package:divido/features/notification/presentation/screens/complete_account_notification_screen.dart';
import 'package:divido/features/notification/presentation/screens/empty_notification_screen.dart';
import 'package:divido/features/notification/presentation/screens/notification_screen.dart';
import 'package:divido/features/notification/presentation/screens/widgets/complete_account_notification_screen_body.dart';

import 'package:divido/features/otp/presentation/screen/reset_otp_screen.dart';
import 'package:divido/features/otp/presentation/screen/reset_password_screen.dart';

import 'package:divido/features/contact_support/presentation/screens/chat_with_support_screen.dart';

import 'package:divido/features/otp/presentation/screen/reset_otp_screen.dart';
import 'package:divido/features/otp/presentation/screen/reset_password_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/agreement_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_info_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_back_id_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_method.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_passport_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_front_id.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_face.dart';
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
    GoRoute(
      path: Routes.personalInformationScreen,
      builder: (context, state) {
        return PersonalInformationScreen();
      },
    ),
    GoRoute(
      path: Routes.personalInformationInfoScreen,
      builder: (context, state) {
        return PersonalInformationInfoScreen();
      },
    ),
    GoRoute(
      path: Routes.personalInformationVerificationMethod,
      builder: (context, state) {
        return PersonalInformationVerificationMethod();
      },
    ),
    GoRoute(
      path: Routes.personalInformationVerificationFace,
      builder: (context, state) {
        return PersonalInformationVerificationFaceScreen();
      },
    ),
    GoRoute(
      path: Routes.personalInformationVerificationFrontId,
      builder: (context, state) {
        return PersonalInformationVerificationFrontIdScreen();
      },
    ),

    GoRoute(
      path: Routes.personalInformationVerificationBackId,
      builder: (context, state) {
        return PersonalInformationVerificationBackIdScreen();
      },
    ),

    GoRoute(
      path: Routes.agreementScreen,
      builder: (context, state) {
        return AgreementScreen();
      },
    ),
    GoRoute(
      path: Routes.personalInformationVerificationPasspordScreen,
      builder: (context, state) {
        return PersonalInformationVerificationPassportScreen();
      },
    ),


    // GoRoute(
    //   path: Routes.chatWithSupportScreen,
    //   builder: (context, state) {
    //     return ChatWithSupportScreen();
    //   },
    // ),
    GoRoute(
      path: Routes.personalInformationScreen,
      builder: (context, state) {
        return PersonalInformationScreen();
      },
    ),
    GoRoute(
      path: Routes.personalInformationInfoScreen,
      builder: (context, state) {
        return PersonalInformationInfoScreen();
      },
    ),
    GoRoute(
      path: Routes.personalInformationVerificationMethod,
      builder: (context, state) {
        return PersonalInformationVerificationMethod();
      },
    ),
    GoRoute(
      path: Routes.personalInformationVerificationFace,
      builder: (context, state) {
        return PersonalInformationVerificationFaceScreen();
      },
    ),
    GoRoute(
      path: Routes.personalInformationVerificationFrontId,
      builder: (context, state) {
        return PersonalInformationVerificationFrontIdScreen();
      },
    ),

    GoRoute(
      path: Routes.personalInformationVerificationBackId,
      builder: (context, state) {
        return PersonalInformationVerificationBackIdScreen();
      },
    ),

    GoRoute(
      path: Routes.agreementScreen,
      builder: (context, state) {
        return AgreementScreen();
      },
    ),
    GoRoute(
      path: Routes.personalInformationVerificationPasspordScreen,
      builder: (context, state) {
        return PersonalInformationVerificationPassportScreen();
      },
    ),
    GoRoute(
      path: Routes.chatWithSupportScreen,
      builder: (context, state) {
        return ChatWithSupportScreen();
      },
    ),
    GoRoute(
      path: Routes.mainNavigationScreen,
      builder: (context, state) {
        return MainNavigationScreen();
      },
    ),
    GoRoute(
      path: Routes.emptyNotificationsScreen,
      builder: (context, state) {
        return EmptyNotificationScreen();
      },
    ),
    GoRoute(
      path: Routes.notificationsScreen,
      builder: (context, state) {
        return NotificationScreen();
      },
    ),
    GoRoute(
      path: Routes.completeaccountnotificationsScreen,
      builder: (context, state) {
        return CompleteAccountNotificationScreen();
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
