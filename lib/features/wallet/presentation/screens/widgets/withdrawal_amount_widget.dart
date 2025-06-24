import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_form_field.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/minimum_price_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WithdrawalAmountWidget extends StatefulWidget {
  const WithdrawalAmountWidget({super.key});

  @override
  State<WithdrawalAmountWidget> createState() => _WithdrawalAmountWidgetState();
}

class _WithdrawalAmountWidgetState extends State<WithdrawalAmountWidget> {
  final TextEditingController _controller = TextEditingController();
  int? selectedAmount;

  final List<int> amounts = [250, 500, 1000, 1500];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFormField(
          controller: _controller,
          hintText: '0.00',
          keyboardType: TextInputType.number,
          readOnly: selectedAmount != null,
          fillColor: const Color(0xffEDEDED),
          suffixIcon: Padding(
            padding: EdgeInsets.only(right: 12.w, top: 14.h),
            child: Text('EGP', style: font16w500.copyWith(color: Colors.grey)),
          ),
        ),
        SizedBox(height: 10.h),
        AppText(
          S().minimumAmount,
          style: font12w500.copyWith(color: Colors.grey),
        ),
        SizedBox(height: 10.h),
        MinimumPriceCard(
          amounts: amounts,
          selectedAmount: selectedAmount,
          onSelect: (value) {
            setState(() {
              selectedAmount = value;
              if (value == null) {
                _controller.clear();
              } else {
                _controller.text = value.toString();
              }
            });
          },
        ),
      ],
    );
  }
}
