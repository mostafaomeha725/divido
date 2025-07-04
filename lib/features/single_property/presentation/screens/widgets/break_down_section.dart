import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/financial_breakdown_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BreakdownSection extends StatefulWidget {
  final String title;
  final String amount;
  final List<BreakdownItem> breakdownItems;
  final String note;

  const BreakdownSection({
    super.key,
    required this.title,
    required this.amount,
    required this.breakdownItems,
    required this.note,
  });

  @override
  State<BreakdownSection> createState() => _BreakdownSectionState();
}

class _BreakdownSectionState extends State<BreakdownSection> {
  bool isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppText(widget.title, style: font14w500),
            const Spacer(),
            AppText(
              widget.amount,
              style: font14w700.copyWith(color: const Color(0xffFF7000)),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        GestureDetector(
          onTap: () => setState(() => isExpanded = !isExpanded),
          child: Row(
            children: [
              AppText(
                isExpanded ? 'Hide breakdown' : 'Show breakdown',
                style: font14w400.copyWith(color: const Color(0xffFF7000)),
              ),
              SizedBox(width: 8.w),
              Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                size: 14.sp,
                color: const Color(0xffFF7000),
              ),
            ],
          ),
        ),
        if (isExpanded) ...[
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: 12.h),
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
            decoration: BoxDecoration(
              color: const Color(0xffDCDCDC),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Column(
              children: [
                ...widget.breakdownItems.expand(
                  (item) => [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: Row(
                        children: [
                          AppText(
                            item.label,
                            style: font14w400.copyWith(
                              fontWeight: item.highlight
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          const Spacer(),
                          AppText(
                            item.amount,
                            style: TextStyle(
                              color: item.highlight
                                  ? const Color(0xffFF7000)
                                  : Colors.black,
                              fontWeight: item.highlight
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontSize: 13.sp,
                            ),
                          ),
                          if (item.label.toLowerCase() != 'net income') ...[
                            SizedBox(width: 4.w),
                            Icon(
                              Icons.info_outline,
                              size: 18.sp,
                              color: Colors.black,
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (item.label.toLowerCase() == 'maintenance')
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        child: Divider(
                          color: Colors.grey.shade400,
                          thickness: 0.8,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: const Color(0xffDCDCDC),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Expanded(child: AppText(widget.note, style: font12w500)),
                if (widget.note != "Includes Divido’s 1.5% service fee")
                  Icon(Icons.info_outline, size: 18.sp, color: Colors.black),
              ],
            ),
          ),
          if (widget.note == "Includes Divido’s 1.5% service fee")
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Divider(color: Colors.grey.shade400, thickness: 0.8),
            ),
        ],
      ],
    );
  }
}
