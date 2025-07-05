import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/exchange_info_item.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CurrencyScreenBody extends StatelessWidget {
  const CurrencyScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Column(
        children: [
          SizedBox(height: 20.h),

          AppSVG(assetName: Assets.moneyExchange, height: 80.h),
          SizedBox(height: 32.h),

          AppText(
            S().viewAssets,
            style: font16w700,
            alignment: AlignmentDirectional.center,
          ),
          SizedBox(height: 52.h),

          // Info List
          ExchangeInfoItem(
            icon: Icons.apartment,
            title: S().propertyPricesEg,
            description: S().propertyPricesNote,
          ),
          SizedBox(height: 32.h),
          ExchangeInfoItem(
            icon: Icons.currency_pound_outlined,
            title: S().transactionsEg,
            description: S().transactionsNote,
          ),
          SizedBox(height: 32.h),
          ExchangeInfoItem(
            icon: Icons.currency_exchange,
            title: S().displayCurrencyNote,
            description: S().convertedValuesNote,
          ),

          const Spacer(),

          AppButton(
            text: S().continueText,
            height: 50.h,
            radius: 12.r,
            textColor: Colors.white,
            color: const Color(0xFFFF7000),
            textSize: 18.sp,
            textWeight: FontWeight.w500,
            onPressed: () {
              // Do something
            },
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
