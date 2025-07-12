import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';

class TopNumbersRow extends StatefulWidget {
  const TopNumbersRow({super.key});

  @override
  State<TopNumbersRow> createState() => _TopNumbersRowState();
}

class _TopNumbersRowState extends State<TopNumbersRow> {
  int selectedNumber = 12;

  @override
  Widget build(BuildContext context) {
    List<int> numbers = [12, 13, 14, 15, 16, 17, 18, 19, 20];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: numbers.map((number) {
          final isSelected = number == selectedNumber;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedNumber = number;
              });
            },
            child: AppText(
              number.toString(),
              style: font14w700.copyWith(
                color: isSelected
                    ? const Color(0xff503E2B)
                    : const Color(0xffCFCFCF),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
