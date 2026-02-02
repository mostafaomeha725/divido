import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/widgets/option_box_currency.dart';
import 'package:divido/features/wallet/data/model/wallet_response.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseCurrencySheetScreenBody extends StatelessWidget {
  const ChooseCurrencySheetScreenBody({
    super.key,
    required this.currencies,
    required this.onChooseCurrency,
  });

  final List<Currency> currencies;
  final Function(Currency currency) onChooseCurrency;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppText(
          S().selectCurrency,
          style: font18w700,
          textPadding: EdgeInsets.symmetric(horizontal: 22.w),
        ),
        SizedBox(height: 16.h),
        OptionBoxCurrency(
          currencies: currencies,
          onChooseCurrency: onChooseCurrency,
        ),
        SizedBox(height: 72.h),
      ],
    );
  }
}
