import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/payment_option_selection_method.dart';
import 'package:flutter/material.dart';

class PaymentMethodSectionDefault extends StatefulWidget {
  const PaymentMethodSectionDefault({super.key});

  @override
  State<PaymentMethodSectionDefault> createState() =>
      _PaymentMethodSectionDefaultState();
}

class _PaymentMethodSectionDefaultState
    extends State<PaymentMethodSectionDefault> {
  String selectedMethod = 'wallet'; // wallet | mastercard

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(33),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText("Payment Method", style: font18w500),
          const SizedBox(height: 16),

          PaymentOptionSelectionMethod(
            isDefault: true,
            assetName: Assets.wallet,
            title: "Wallet",
            subtitle: "Default",
            isSelected: selectedMethod == 'wallet',
            onTap: () {
              setState(() {
                selectedMethod = 'wallet';
              });
            },
          ),

          const SizedBox(height: 14),

          /// 🟠 Option 2 - Card
          PaymentOptionSelectionMethod(
            assetName: Assets.creditcard,
            title: "MasterCard",
            subtitle: "********365",
            isSelected: selectedMethod == 'card',
            onTap: () {
              setState(() {
                selectedMethod = 'card';
              });
            },
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
