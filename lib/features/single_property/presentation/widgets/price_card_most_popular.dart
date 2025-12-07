import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

String formatCurrency(int number) {
  if (number >= 1000000) {
    return "${(number / 1000000).toStringAsFixed(number % 1000000 == 0 ? 0 : 1)}M";
  } else if (number >= 1000) {
    return "${(number / 1000).toStringAsFixed(number % 1000 == 0 ? 0 : 1)}K";
  } else {
    return number.toString();
  }
}

class PriceCardMostPopular extends StatelessWidget {
  final List<int> amounts;
  final int? selectedAmount;
  final void Function(int? amount) onSelect;

  const PriceCardMostPopular({
    super.key,
    required this.amounts,
    required this.selectedAmount,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: amounts.map((amount) {
        final isSelected = selectedAmount == amount;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: GestureDetector(
              onTap: () => onSelect(isSelected ? null : amount),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xffFF7000)
                      : const Color(0xffEDEDED),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.only(top: 2.h),
                  child: AppText(
                    '${formatCurrency(amount)} EGP',
                    alignment: AlignmentDirectional.center,
                    style: font14w400.copyWith(
                      color: isSelected ? Colors.white : Colors.black54,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
