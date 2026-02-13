import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/widgets/learn_with_divido_tab_content.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LearnWithDividoTabSection extends StatefulWidget {
  const LearnWithDividoTabSection({super.key});

  @override
  State<LearnWithDividoTabSection> createState() =>
      _LearnWithDividoTabSectionState();
}

class _LearnWithDividoTabSectionState extends State<LearnWithDividoTabSection> {
  int selectedIndex = 0;
  final List<String> tabs = [S().learn, S().stories, S().insights];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 24.h),
          Row(
            children: List.generate(tabs.length, (index) {
              final isSelected = selectedIndex == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Column(
                    children: [
                      AppText(
                        tabs[index],
                        alignment: AlignmentDirectional.center,
                        style: font18w500.copyWith(
                          color: isSelected
                              ? const Color(0xffFF7000)
                              : const Color(0xff8A8A8A),
                        ),
                      ),
                      SizedBox(height: 8.h),
                    ],
                  ),
                ),
              );
            }),
          ),

          Stack(
            children: [
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(height: 2.h, color: const Color(0xffE5E5E7)),
              ),

              Row(
                children: List.generate(tabs.length, (index) {
                  final isSelected = selectedIndex == index;
                  return Expanded(
                    child: Container(
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xffFF7000)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),

          LearnWithDividoTabContent(selectedIndex: selectedIndex),
        ],
      ),
    );
  }
}
