import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/widgets/payment_option_selection_method.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentMethodSectionDefault extends StatefulWidget {
  const PaymentMethodSectionDefault({
    super.key,
    this.istrue = true,
    this.onSelected,
  });
  final bool istrue;
  final Function(String)? onSelected;
  @override
  State<PaymentMethodSectionDefault> createState() =>
      _PaymentMethodSectionDefaultState();
}

class _PaymentMethodSectionDefaultState
    extends State<PaymentMethodSectionDefault> {
  String selectedMethod = S().wallet;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.istrue ? Colors.white : null,
        borderRadius: BorderRadius.circular(33.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(S().paymentMethod, style: font18w500),
          SizedBox(height: 16.h),
          PaymentOptionSelectionMethod(
            isDefault: true,
            assetName: Assets.wallet,
            title: S().wallet,
            subtitle: S().defaultText,
            isSelected: selectedMethod == S().wallet,
            onTap: () {
              widget.onSelected?.call(S().wallet);
              setState(() {
                selectedMethod = S().wallet;
              });
            },
          ),
          SizedBox(height: 14.h),
          PaymentOptionSelectionMethod(
            assetName: Assets.creditcard,
            title: S().masterCard,
            subtitle: "",

            // subtitle: "********365",
            isSelected: selectedMethod == S().card,
            onTap: () {
              widget.onSelected?.call(S().card);
              setState(() {
                selectedMethod = S().card;
              });
            },
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
