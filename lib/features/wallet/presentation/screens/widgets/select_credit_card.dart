import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectCreditCard extends StatefulWidget {
  const SelectCreditCard({super.key});

  @override
  State<SelectCreditCard> createState() => _SelectCreditCardState();
}

class _SelectCreditCardState extends State<SelectCreditCard> {
  String selectedBank = S().banqueMisr;

  final List<Map<String, String>> banks = [
    {
      'name': S().banqueMisr,
      'image': Assets.bankMisr,
      'masked': '************123',
    },
    {'name': S().bankCIB, 'image': Assets.bankCIB, 'masked': '************123'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: banks.map((bank) {
        final bool isSelected = selectedBank == bank['name'];

        Color backgroundColor = Colors.white;
        Color borderColor = Colors.black26;
        Widget? innerCircle;

        if (isSelected) {
          backgroundColor = const Color(0xFFFFF4EB);
          borderColor = const Color(0xFFFF7000);
          innerCircle = Center(
            child: Container(
              width: 10.w,
              height: 10.h,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFFF7000),
              ),
            ),
          );
        }

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedBank = bank['name']!;
            });
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 8.h),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            decoration: BoxDecoration(
              color: backgroundColor,
              border: Border.all(color: borderColor, width: 1.5.w),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                AppSVG(assetName: bank['image']!),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(bank['name']!, style: font18w400),
                      SizedBox(height: 4.h),
                      AppText(
                        bank['masked']!,
                        style: font14w400.copyWith(
                          color: const Color(0xff8A8A8A),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 22.w,
                  height: 22.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: borderColor, width: 2.w),
                  ),
                  child: innerCircle,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
