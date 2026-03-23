import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/currency/currency_cubit.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/extensions/extensions.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/cubits/currencies/currencies_cubit.dart';
import 'package:divido/features/profile/presentation/screen/choose_currency_sheet_screen.dart';
import 'package:divido/features/profile/presentation/screen/choose_language_sheet_screen.dart';
import 'package:divido/features/profile/presentation/widgets/custom_toggle_switch.dart';
import 'package:divido/features/profile/presentation/widgets/feature_preferences.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PreferencesScreenBody extends StatelessWidget {
  const PreferencesScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLang = Localizations.localeOf(context).languageCode;
    final String otherLangText = currentLang == 'en'
        ? 'English'
        : 'Arabic';

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          SizedBox(height: 32.h),
          FeaturePreferences(
            assetName: Assets.language,
            title: S().language,
            subtitle: otherLangText,
            onTap: () {
              ChooseLanguageSheetScreen.chooseLanguageSheetScreen(
                context: context,
              );
            },
          ),
          SizedBox(height: 16.h),
          ValueListenableBuilder<String>(
            valueListenable: sl<CurrencyNotifier>(),
            builder: (context, currentCurrency, _) {
              return BlocListener<CurrenciesCubit, CurrenciesState>(
                listenWhen: (previous, current) {
                  return current is CurrenciesSuccess;
                },
                listener: (context, state) {
                  if (state is CurrenciesSuccess) {
                    currentCurrency = state.currencies.keys.first;
                    ChooseCurrencySheetScreen.chooseCurrencySheetScreen(
                      context: context,
                      currencies: state.currencies.values.toList(),
                      onChooseCurrency: (currency) {
                        context.read<CurrenciesCubit>().setCurrency(
                          currency.id.toInt(),
                        );
                      },
                    );
                  }
                },

                child: FeaturePreferences(
                  assetName: Assets.currency,
                  title: S().currency,
                  subtitle: currentCurrency,
                  onTap: () {
                    context.read<CurrenciesCubit>().getCurrencies();
                  },
                ),
              );
            },
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.symmetric(
              vertical: 5.h,
              horizontal: 6.w,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: Colors.grey.shade200,
            ),
            child: ListTile(
              title: Row(
                children: [
                  AppSVG(
                    assetName: Assets.pushNotification,
                    width: 20.sp,
                    height: 20.sp,
                  ),
                  SizedBox(width: 6.w),
                  AppText(
                    S().enablePushNotifications,
                    style: font14w700.copyWith(fontSize: 14.sp),
                  ),
                ],
              ),
              subtitle: Padding(
                padding: EdgeInsets.only(top: 6.h),
                child: AppText(
                  S().enablePushNotificationsDesc,
                  style: font12w400.copyWith(
                    fontSize: 12.sp,
                    color: const Color(0xff8A8A8A),
                  ),
                  overflow: TextOverflow.visible,
                ),
              ),
              trailing: const CustomToggleSwitch(),
            ),
          ),
        ],
      ),
    );
  }
}
