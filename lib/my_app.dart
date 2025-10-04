import 'package:divido/core/localization/localization_cubit.dart';
import 'package:divido/core/localization/localization_state.dart';
import 'package:divido/core/cache/preferences_storage.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/routes/app_routes.dart';
import 'package:divido/core/theme/light_theme.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(420, 910),
      minTextAdapt: true,
      splitScreenMode: true,
      useInheritedMediaQuery: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<LocalizationCubit>(
              create: (context) => LocalizationCubit(),
            ),
          ],
          child: BlocBuilder<LocalizationCubit, LocalizationState>(
            buildWhen: (previous, current) =>
                current is UpdateLocalizationState,
            builder: (context, state) {
              return MaterialApp.router(
                key: ValueKey(sl<PreferencesStorage>().getCurrentLanguage()),
                title: 'Divido',
                builder: EasyLoading.init(),
                routerConfig: routes,
                debugShowCheckedModeBanner: false,
                themeMode: ThemeMode.light,
                theme: lightTheme,
                locale: Locale(sl<PreferencesStorage>().getCurrentLanguage()),
                supportedLocales: S.delegate.supportedLocales,
                localizationsDelegates: const [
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
}
