import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TimeRangeSelectorWidget extends StatelessWidget {
  const TimeRangeSelectorWidget({
    super.key,
    this.selectedRange = '1M',
    this.onRangeSelected,
  });

  final String selectedRange;
  final ValueChanged<String>? onRangeSelected;

  static const List<String> ranges = ['1D', '1M', '3M', '1Y', '3Y', '5Y'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: ranges.map((range) {
        final bool isSelected = range == selectedRange;
        return GestureDetector(
          onTap: () => onRangeSelected?.call(range),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(
                range,
                style: isSelected
                    ? font14w400
                    : font12w400.copyWith(color: const Color(0xff9092A7)),
              ),
              SizedBox(height: 4.h),
              Container(
                height: 2.h,
                width: 40.w,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xffFF7000)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(1.r),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
