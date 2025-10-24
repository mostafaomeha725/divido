import 'package:divido/core/cache/preferences_storage.dart';
import 'package:divido/core/cache/preferences_storage_keys.dart';
import 'package:divido/core/currency/currency_cubit.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptionBoxCurrency extends StatefulWidget {
  const OptionBoxCurrency({super.key});

  @override
  State<OptionBoxCurrency> createState() => _OptionBoxCurrencyState();
}

class _OptionBoxCurrencyState extends State<OptionBoxCurrency> {
  late String selectedCurrency;

  final List<Map<String, String>> currencies = [
    {'code': 'EGP', 'name': S().egyptianPound, 'flag': '🇪🇬'},
    {'code': 'SAR', 'name': S().saudiRiyal, 'flag': '🇸🇦'},
    {'code': 'USD', 'name': S().usDollar, 'flag': '🇺🇸'},
    {'code': 'AED', 'name': S().uaeDirham, 'flag': '🇦🇪'},
    {'code': 'EUR', 'name': S().euro, 'flag': '🇪🇺'},
    {'code': 'GBP', 'name': S().britishPound, 'flag': '🇬🇧'},
  ];

  @override
  void initState() {
    super.initState();
    selectedCurrency = sl<PreferencesStorage>().getString(
      key: PreferencesKeys.currentCurrency,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: currencies.map((currency) {
          final isSelected = currency['code'] == selectedCurrency;
          final borderColor = isSelected
              ? const Color(0xffFF7000)
              : Colors.grey.shade400;
          final bgColor = isSelected
              ? const Color(0xFFFFF4EB)
              : Colors.white;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCurrency = currency['code']!;
              });

              sl<CurrencyNotifier>().changeCurrency(
                currency['code']!,
              );
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 8.h),
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 14.h,
              ),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: borderColor, width: 1.5),
              ),
              child: Row(
                children: [
                  AppText(currency['flag']!, style: font22w700),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          currency['code']!,
                          style: font18w700,
                          textPadding: EdgeInsets.only(top: 6.h),
                        ),
                        SizedBox(width: 4.w),
                        AppText(
                          currency['name']!,
                          style: font14w400.copyWith(
                            color: const Color(0xff8A8A8A),
                          ),
                          textPadding: EdgeInsets.only(top: 8.h),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 22.w,
                    height: 22.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: borderColor,
                        width: 2,
                      ),
                    ),
                    child: isSelected
                        ? Center(
                            child: Container(
                              width: 10.w,
                              height: 10.h,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xffFF7000),
                              ),
                            ),
                          )
                        : null,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
