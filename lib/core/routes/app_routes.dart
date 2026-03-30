import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/features/auth/forget_password/cubit/forgot_password_cubit.dart';
import 'package:divido/features/auth/forget_password/forget_password_screen.dart';
import 'package:divido/features/auth/login/cubit/login_cubit.dart';
import 'package:divido/features/auth/login/login_screen.dart';
import 'package:divido/features/auth/otp/cubit/verify_otp_cubit.dart';
import 'package:divido/features/auth/otp/model/otp_args.dart';
import 'package:divido/features/auth/otp/otp_screen.dart';
import 'package:divido/features/auth/otp/reset_otp_screen.dart';
import 'package:divido/features/auth/register/cubit/register_cubit.dart';
import 'package:divido/features/auth/register/register_screen.dart';
import 'package:divido/features/auth/reset_password/cubit/reset_password_cubit.dart';
import 'package:divido/features/auth/reset_password/model/reset_password_args.dart';
import 'package:divido/features/auth/reset_password/reset_password_screen.dart';
import 'package:divido/features/contact_support/presentation/screens/chat_with_support_screen.dart';
import 'package:divido/features/home/presentation/screens/main_navigation_screen.dart';
import 'package:divido/features/investment/presentation/screen/checkout_portfolio_screen.dart';
import 'package:divido/features/investment/presentation/screen/get_started_portfolio_screen.dart';
import 'package:divido/features/investment/presentation/screen/investment_screen.dart';
import 'package:divido/features/investment/presentation/screen/my_properties_screen.dart';
import 'package:divido/features/investment/presentation/screen/portfolio_details_screen.dart';
import 'package:divido/features/investment/presentation/screen/view_investment_amount_screen.dart';
import 'package:divido/features/investment/presentation/screen/view_portfolio_amount_details_screen.dart';
import 'package:divido/features/notification/presentation/cubit/notification_cubit.dart';
import 'package:divido/features/notification/presentation/screens/complete_account_notification_screen.dart';
import 'package:divido/features/notification/presentation/screens/empty_notification_screen.dart';
import 'package:divido/features/notification/presentation/screens/notification_screen.dart';
import 'package:divido/features/profile/data/model/account_info_response.dart';
import 'package:divido/features/profile/presentation/cubits/currencies/currencies_cubit.dart';
import 'package:divido/features/profile/presentation/cubits/favorites/favorites_cubit.dart';
import 'package:divido/features/profile/presentation/screen/preferences_screen.dart';
import 'package:divido/features/profile/presentation/screen/account_info_screen.dart';
import 'package:divido/features/profile/presentation/screen/book_marks_screen.dart';
import 'package:divido/features/profile/presentation/screen/divido_voice_screen.dart';
import 'package:divido/features/profile/presentation/screen/feedback_and_survey_screen.dart';
import 'package:divido/features/profile/presentation/screen/learn_with_divido_screen.dart';
import 'package:divido/features/profile/presentation/screen/security_and_privacy_screen.dart';
import 'package:divido/features/referral/cubit/referral_stats_cubit.dart';
import 'package:divido/features/referral/page/referrals_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/agreement_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_info_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_back_id_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_face.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_front_id.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_method.dart';
import 'package:divido/features/setup_profile/presentation/screen/personal_information_verification_passport_screen.dart';
import 'package:divido/features/single_property/data/models/full_image_viewer_args.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_calculator_cubit.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_cubit.dart';
import 'package:divido/features/single_property/presentation/cubit/single_property_cubit.dart';
import 'package:divido/features/single_property/presentation/screens/financial_breakdown_screen.dart';
import 'package:divido/features/single_property/presentation/screens/property_screen.dart';
import 'package:divido/features/single_property/presentation/screens/virtual_tour_screen.dart';
import 'package:divido/features/single_property/presentation/widgets/full_image_viewer_overlay.dart';
import 'package:divido/features/splash/presentation/screen/on_boarding_screen.dart';
import 'package:divido/features/splash/presentation/screen/splash_screen.dart';
import 'package:divido/features/wallet/data/model/deposite_args.dart';
import 'package:divido/features/wallet/presentation/screens/add_new_bank_screen.dart';
import 'package:divido/features/wallet/presentation/screens/add_new_card_screen.dart';
import 'package:divido/features/wallet/presentation/screens/all_transactions_screen.dart';
import 'package:divido/features/wallet/presentation/screens/currency_screen.dart';
import 'package:divido/features/wallet/presentation/screens/deposit_screen.dart';
import 'package:divido/features/wallet/presentation/screens/withdraw_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
        return BlocProvider(
          create: (context) => sl<LoginCubit>(),
          child: LoginScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.registerScreen,
      builder: (context, state) {
        return BlocProvider(
          create: (context) => sl<RegisterCubit>(),
          child: RegisterScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.forgetPassowrdScreen,
      builder: (context, state) {
        return BlocProvider(
          create: (context) => sl<ForgotPasswordCubit>(),
          child: ForgetPasswordScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.resetPasswordScreen,
      builder: (context, state) {
        final args = state.extra as ResetPasswordArgs?;
        return BlocProvider(
          create: (context) => sl<ResetPasswordCubit>(),
          child: ResetPasswordScreen(args: args),
        );
      },
    ),
    GoRoute(
      path: Routes.otpScreen,
      builder: (context, state) {
        final args = state.extra as OtpArgs;

        return BlocProvider(
          create: (context) => sl<VerifyOtpCubit>(),
          child: OtpScreen(args: args),
        );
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
    // GoRoute(
    //   path: Routes.personalInformationScreen,
    //   builder: (context, state) {
    //     return PersonalInformationScreen();
    //   },
    // ),
    // GoRoute(
    //   path: Routes.personalInformationInfoScreen,
    //   builder: (context, state) {
    //     return PersonalInformationInfoScreen();
    //   },
    // ),
    // GoRoute(
    //   path: Routes.personalInformationVerificationMethod,
    //   builder: (context, state) {
    //     return PersonalInformationVerificationMethod();
    //   },
    // ),
    // GoRoute(
    //   path: Routes.personalInformationVerificationFace,
    //   builder: (context, state) {
    //     return PersonalInformationVerificationFaceScreen();
    //   },
    // ),
    // GoRoute(
    //   path: Routes.personalInformationVerificationFrontId,
    //   builder: (context, state) {
    //     return PersonalInformationVerificationFrontIdScreen();
    //   },
    // ),

    // GoRoute(
    //   path: Routes.personalInformationVerificationBackId,
    //   builder: (context, state) {
    //     return PersonalInformationVerificationBackIdScreen();
    //   },
    // ),

    // GoRoute(
    //   path: Routes.agreementScreen,
    //   builder: (context, state) {
    //     return AgreementScreen();
    //   },
    // ),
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
        return MainNavigationScreen(key: mainNavigationKey);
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
        return BlocProvider(
          create: (context) => sl<NotificationCubit>(),
          child: NotificationScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.completeAccountNotificationsScreen,
      builder: (context, state) {
        final args = state.extra as SetupSteps;
        return CompleteAccountNotificationScreen(setupSteps: args);
      },
    ),
    GoRoute(
      path: Routes.allTransactionsScreen,
      builder: (context, state) {
        return AllTransactionsScreen();
      },
    ),
    GoRoute(
      path: Routes.withdrawScreen,
      builder: (context, state) {
        final price = state.extra as String;
        return WithdrawScreen(price: price);
      },
    ),

    GoRoute(
      path: Routes.depositScreen,
      builder: (context, state) {
        final args = state.extra as DepositArgs;

        return BlocProvider.value(
          value: args.walletCubit,
          child: DepositScreen(price: args.amount.toString()),
        );
      },
    ),
    GoRoute(
      path: Routes.addNewCardScreen,
      builder: (context, state) {
        return AddNewCardScreen();
      },
    ),
    GoRoute(
      path: Routes.addNewBankScreen,
      builder: (context, state) {
        return AddNewBankScreen();
      },
    ),
    GoRoute(
      path: Routes.currencyScreen,
      builder: (context, state) {
        return CurrencyScreen();
      },
    ),
    GoRoute(
      path: Routes.propertyScreen,
      builder: (context, state) {
        final propertyId = state.extra as String;

        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => sl<SinglePropertyCubit>()),
            BlocProvider(create: (context) => sl<InvestmentCubit>()),
            BlocProvider(create: (context) => sl<InvestmentCalculatorCubit>()),
            BlocProvider(create: (context) => sl<FavoritesCubit>()),
          ],
          child: PropertyScreen(propertyId: propertyId),
        );
      },
    ),
    GoRoute(
      path: Routes.fullImageViewerScreen,
      pageBuilder: (context, state) {
        final args = state.extra as FullImageViewerArgs;

        return CustomTransitionPage(
          opaque: false,
          barrierColor: Colors.black.withValues(alpha: 0.5),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: FullImageViewerOverlay(
            images: args.images,
            initialImage: args.initialImage,
          ),
        );
      },
    ),
    GoRoute(
      path: Routes.financialBreakdownScreen,
      builder: (context, state) {
        return FinancialBreakdownScreen();
      },
    ),
    GoRoute(
      path: Routes.virtualTourScreen,
      builder: (context, state) {
        return VirtualTourScreen();
      },
    ),
    GoRoute(
      path: Routes.investmentScreen,
      builder: (context, state) {
        return BlocProvider(
          create: (context) => sl<InvestmentCubit>(),
          child: InvestmentScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.viewInvestmentAmountScreen,
      builder: (context, state) {
        return ViewInvestmentAmountScreen();
      },
    ),
    GoRoute(
      path: Routes.portofolioDetailsScreen,
      builder: (context, state) {
        return PortfolioDetailsScreen();
      },
    ),
    GoRoute(
      path: Routes.getStartedPortofolioScreen,
      builder: (context, state) {
        return GetStartedPortfolioScreen();
      },
    ),
    GoRoute(
      path: Routes.checkoutPortofolioScreen,
      builder: (context, state) {
        return CheckoutPortfolioScreen();
      },
    ),
    GoRoute(
      path: Routes.viewPortfolioAmountDetailsScreen,
      builder: (context, state) {
        return ViewPortfolioAmountDetailsScreen();
      },
    ),
    GoRoute(
      path: Routes.myPropertiesScreen,
      builder: (context, state) {
        return const MyPropertiesScreen();
      },
    ),
    GoRoute(
      path: Routes.referralsScreen,
      builder: (context, state) {
        return BlocProvider(
          create: (context) => sl<ReferralStatsCubit>()..getReferralStats(),
          child: const ReferralsScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.accountInfoScreen,
      builder: (context, state) {
        return AccountInfoScreen();
      },
    ),
    GoRoute(
      path: Routes.bookMarksScreen,
      builder: (context, state) {
        return BlocProvider(
          create: (context) => sl<FavoritesCubit>(),
          child: BookMarksScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.preferencesScreen,
      builder: (context, state) {
        return BlocProvider(
          create: (context) => sl<CurrenciesCubit>(),
          child: PreferencesScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.securityAndPrivacyScreen,
      builder: (context, state) {
        return SecurityAndPrivacyScreen();
      },
    ),
    GoRoute(
      path: Routes.feedbackAndSurveyScreen,
      builder: (context, state) {
        return const FeedbackAndSurveyScreen();
      },
    ),
    GoRoute(
      path: Routes.learnWithDividoScreen,
      builder: (context, state) {
        return LearnWithDividoScreen();
      },
    ),
    GoRoute(
      path: Routes.dividoVoiceScreen,
      builder: (context, state) {
        return DividoVoiceScreen();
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
