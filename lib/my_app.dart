import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/cache/preferences_storage.dart';
import 'core/di/services_locator.dart';
import 'core/localization/localization_cubit.dart';
import 'core/localization/localization_state.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/dark_theme.dart';
import 'core/theme/light_theme.dart';
import 'generated/l10n.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      useInheritedMediaQuery: true,
      
      builder: (context, child) {
        return MultiBlocProvider(
          providers: providers,
          child: BlocBuilder<LocalizationCubit, LocalizationState>(
            buildWhen: (previous, current) {
              return current is UpdateLocalizationState;
            },

            builder: (context, state) {
              return MaterialApp.router(
                key: ValueKey(sl<PreferencesStorage>().getCurrentLanguage()),
                title: 'WatanSooq',
                routerConfig: routes,
                debugShowCheckedModeBanner: false,
                themeMode: ThemeMode.light,
                darkTheme: darkTheme,
                theme: lightTheme,
                locale: Locale(sl<PreferencesStorage>().getCurrentLanguage()),
                supportedLocales: S.delegate.supportedLocales,
                localizationsDelegates: [
                  S.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                ],
              );
            },
          ),
        );
      },
    );
  }

  final providers = [BlocProvider(create: (context) => LocalizationCubit())];

  final supportedLocales = const [Locale('ar'), Locale('en')];
}
