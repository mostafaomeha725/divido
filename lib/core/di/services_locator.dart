import 'package:dio/dio.dart';
import 'package:divido/core/currency/currency_cubit.dart';
import 'package:divido/features/auth/forget_password/cubit/forgot_password_cubit.dart'
    show ForgotPasswordCubit;
import 'package:divido/features/auth/login/cubit/login_cubit.dart';
import 'package:divido/features/auth/otp/cubit/verify_otp_cubit.dart';
import 'package:divido/features/auth/register/cubit/register_cubit.dart';
import 'package:divido/features/auth/reset_password/cubit/reset_password_cubit.dart';
import 'package:divido/features/home/presentation/cubit/property_cubit.dart';
import 'package:divido/features/notification/presentation/cubit/notification_cubit.dart';
import 'package:divido/features/profile/data/repository/currencies_repository.dart';
import 'package:divido/features/profile/presentation/cubits/account_info/account_info_cubit.dart';
import 'package:divido/features/profile/presentation/cubits/currencies/currencies_cubit.dart';
import 'package:divido/features/profile/presentation/cubits/academy_insights/academy_insights_cubit.dart';
import 'package:divido/features/profile/presentation/cubits/academy_lessons/academy_lessons_cubit.dart';
import 'package:divido/features/profile/presentation/cubits/academy_stories/academy_stories_cubit.dart';
import 'package:divido/features/profile/presentation/cubits/divido_voice/divido_voice_cubit.dart';
import 'package:divido/features/profile/presentation/cubits/favorites/favorites_cubit.dart';
import 'package:divido/features/investment/presentation/cubit/available_properties_cubit.dart';
import 'package:divido/features/investment/presentation/cubit/calculator_with_net_cubit.dart';
import 'package:divido/features/investment/presentation/cubit/portfolio_cubit.dart';
import 'package:divido/features/referral/cubit/referral_stats_cubit.dart';
import 'package:divido/features/rewards/presentation/cubit/reward_tier_cubit.dart';
import 'package:divido/features/setup_profile/presentation/screen/cubit/setup_profile_cubit.dart';
import 'package:divido/features/single_property/data/repository/investment_repository.dart';
import 'package:divido/features/single_property/data/repository/single_property_repository.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_calculator_cubit.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_cubit.dart';
import 'package:divido/features/single_property/presentation/cubit/single_property_cubit.dart';
import 'package:divido/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '/core/cache/preferences_storage.dart';
import '/core/cache/secure_storage.dart';
import '/core/network/network_service.dart';

final sl = GetIt.instance;

class ServicesLocator {
  Future<void> init() async {
    /// Storage
    _initFlutterSecureStorage();
    await _initSharedPreferencesStorage();

    /// Dio Service
    _initDioService();

    /// Currency Notifier
    sl.registerLazySingleton(() => CurrencyNotifier());

    /// Other feature inits (if needed later)
    // _initAppLayout();
    _initLogin();
    _initRegister();
    _initVerifyOtp();
    _initForgotPassword();
    _initResetPassword();
    _initSetupProfile();
    _initProperty();
    _initWallet();
    _initAccountInfo();
    _initNotifications();
    _initRewardTier();
    _initCurrencies();
    _initSingleProperty();
    _initInvestment();
    _initFavorites();
    _initDividoVoice();
    _initAcademyStories();
    _initAcademyLessons();
    _initAcademyInsights();
    _initInvestmentCalculator();
    _initReferralStats();
    _initAvailableProperties();
    _initPortfolio();
    _initCalculatorWithNet();
  }

  Future<void> _initCalculatorWithNet() async {
    sl.registerFactory(() => CalculatorWithNetCubit(sl()));
  }

  Future<void> _initPortfolio() async {
    sl.registerFactory(() => PortfolioCubit(sl()));
  }

  Future<void> _initAvailableProperties() async {
    sl.registerFactory(() => AvailablePropertiesCubit(sl()));
  }

  Future<void> _initReferralStats() async {
    sl.registerFactory(() => ReferralStatsCubit(sl()));
  }

  Future<void> _initInvestmentCalculator() async {
    sl.registerFactory(() => InvestmentCalculatorCubit(sl()));
  }

  Future<void> _initFavorites() async {
    sl.registerFactory(() => FavoritesCubit(sl()));
  }

  Future<void> _initDividoVoice() async {
    sl.registerFactory(() => DividoVoiceCubit(sl()));
  }

  Future<void> _initAcademyStories() async {
    sl.registerFactory(() => AcademyStoriesCubit(sl()));
  }

  Future<void> _initAcademyLessons() async {
    sl.registerFactory(() => AcademyLessonsCubit(sl()));
  }

  Future<void> _initAcademyInsights() async {
    sl.registerFactory(() => AcademyInsightsCubit(sl()));
  }

  Future<void> _initLogin() async {
    sl.registerFactory(() => LoginCubit(sl()));
  }

  Future<void> _initRegister() async {
    sl.registerFactory(() => RegisterCubit(sl()));
  }

  Future<void> _initVerifyOtp() async {
    sl.registerFactory(() => VerifyOtpCubit(sl()));
  }

  Future<void> _initForgotPassword() async {
    sl.registerFactory(() => ForgotPasswordCubit(sl()));
  }

  Future<void> _initResetPassword() async {
    sl.registerFactory(() => ResetPasswordCubit(sl()));
  }

  Future<void> _initSetupProfile() async {
    sl.registerFactory(() => SetupProfileCubit(sl()));
  }

  Future<void> _initProperty() async {
    sl.registerFactory(() => PropertyCubit(sl()));
  }

  Future<void> _initWallet() async {
    sl.registerFactory(() => WalletCubit(sl()));
  }

  Future<void> _initAccountInfo() async {
    sl.registerFactory(() => AccountInfoCubit());
  }

  Future<void> _initNotifications() async {
    sl.registerFactory(() => NotificationCubit(sl()));
  }

  Future<void> _initRewardTier() async {
    sl.registerFactory(() => RewardTierCubit(sl()));
  }

  Future<void> _initCurrencies() async {
    sl.registerLazySingleton(() => CurrenciesRepository(sl()));
    sl.registerFactory(() => CurrenciesCubit(sl()));
  }

  Future<void> _initSingleProperty() async {
    sl.registerLazySingleton(() => SinglePropertyRepository(sl()));
    sl.registerFactory(() => SinglePropertyCubit(sl()));
  }

  Future<void> _initInvestment() async {
    sl.registerLazySingleton(() => InvestmentRepository(sl()));
    sl.registerFactory(() => InvestmentCubit(sl()));
  }

  Future<void> _initSharedPreferencesStorage() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    sl.registerLazySingleton(() => PreferencesStorage(sharedPreferences));
  }

  void _initFlutterSecureStorage() {
    final secureStorage = FlutterSecureStorage();
    sl.registerLazySingleton(() => SecureStorage(secureStorage));
  }
}

void _initDioService() {
  sl.registerLazySingleton(() => NetworkService(Dio()));
}
