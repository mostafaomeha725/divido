import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/currency/currency_cubit.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/cubits/currencies/currencies_cubit.dart';
import 'package:divido/features/profile/presentation/screen/choose_currency_sheet_screen.dart';
import 'package:divido/features/wallet/data/model/wallet_response.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletAppbar extends StatelessWidget {
  const WalletAppbar({super.key, this.currency, required this.onChooseCurrency});

  final Currency? currency;
  final Function(Currency currency) onChooseCurrency;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(S().myWallet, style: font18w700),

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
                      onChooseCurrency: onChooseCurrency,
                    );
                  }
                },

                child: InkWell(
                  onTap: () async {
                    context.read<CurrenciesCubit>().getCurrencies();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xff8A8A8A),
                      ),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Row(
                      children: [
                        AppImage(
                          imageUrl: currency?.icon ?? Assets.egypt,
                          width: 18.w,
                          height: 18.h,
                        ),
                        SizedBox(width: 6.w),
                        Padding(
                          padding: EdgeInsets.only(top: 6.h),
                          child: AppText(
                            currency?.currencyCode ?? '',
                            style: font16w400,
                            alignment: AlignmentDirectional.center,
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios, size: 13.sp),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
