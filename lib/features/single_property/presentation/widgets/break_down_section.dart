import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/widgets/break_down_item.dart';
import 'package:divido/generated/l10n.dart';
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
            AppText(widget.title, style: font14w700),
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
                isExpanded ? S().hideBreakdown : S().showBreakdown,
                style: font14w400.copyWith(color: const Color(0xffFF7000)),
              ),
              SizedBox(width: 4.w),
              Padding(
                padding: EdgeInsets.only(bottom: 2.w),
                child: Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 18.sp,
                  color: const Color(0xffFF7000),
                ),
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
                ...widget.breakdownItems.expand((item) {
                  final isMaintenance =
                      item.label.trim().toLowerCase() ==
                      S().maintenance.trim().toLowerCase();

                  final isNetIncome =
                      item.label.trim().toLowerCase() ==
                      S().netIncome.trim().toLowerCase();

                  return [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: Row(
                        children: [
                          AppText(item.label, style: font14w500),
                          const Spacer(),
                          AppText(
                            item.amount,
                            style: TextStyle(
                              color: item.highlight
                                  ? const Color(0xffFF7000)
                                  : Colors.black,
                              fontWeight: item.highlight
                                  ? FontWeight.bold
                                  : FontWeight.w700,
                              fontSize: 13.sp,
                            ),
                          ),
                          if (!isNetIncome) ...[
                            SizedBox(width: 4.w),
                            Padding(
                              padding: EdgeInsets.only(bottom: 4.w),
                              child: Icon(
                                Icons.info_outline,
                                size: 18.sp,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    if (isMaintenance)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: Divider(
                          color: Colors.grey.shade400,
                          thickness: 0.8,
                        ),
                      ),
                  ];
                }),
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
            child: widget.note == S().serviceFeeNote
                ? Center(
                    child: AppText(
                      widget.note,
                      style: font12w500,
                      alignment: AlignmentDirectional.center,
                    ),
                  )
                : Row(
                    children: [
                      Expanded(child: AppText(widget.note, style: font12w500)),
                      Icon(
                        Icons.info_outline,
                        size: 18.sp,
                        color: Colors.black,
                      ),
                    ],
                  ),
          ),

          if (widget.note == S().serviceFeeNote)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Divider(color: Colors.grey.shade400, thickness: 0.8),
            ),
        ],
      ],
    );
  }
}
