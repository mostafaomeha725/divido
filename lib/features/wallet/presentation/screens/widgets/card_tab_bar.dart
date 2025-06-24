import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardTabsBar extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final Function(int) onTabSelected;

  const CardTabsBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(tabs.length, (index) {
        final isSelected = index == selectedIndex;
        return Expanded(
          child: GestureDetector(
            onTap: () => onTabSelected(index),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 6.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xffff7000)
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(50.r),
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    tabs[index] == S().card
                        ? Icons.credit_card
                        : tabs[index] == S().bank
                        ? Icons.account_balance
                        : Icons.apple,
                    size: 16.sp,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                  SizedBox(width: 8.w),
                  AppText(
                    tabs[index],
                    textPadding: EdgeInsets.only(top: 4.h),
                    style: font18w500.copyWith(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
