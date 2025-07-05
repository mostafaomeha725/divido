import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/deposit_successful_sheet.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CardListView extends StatelessWidget {
  final List<Map<String, dynamic>> cards;
  final int selectedIndex;
  final Function(int) onCardTap;

  const CardListView({
    super.key,
    required this.cards,
    required this.selectedIndex,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...List.generate(cards.length, (index) {
          final card = cards[index];
          final isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () => onCardTap(index),
            child: Container(
              margin: EdgeInsets.only(bottom: 16.h),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isSelected
                      ? [Colors.black, Colors.black]
                      : [Colors.grey.shade600, Colors.grey.shade400],
                ),
                borderRadius: BorderRadius.circular(16.r),
                border: isSelected
                    ? Border.all(color: const Color(0xffff7000), width: 2.w)
                    : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppSVG(
                        assetName: card['image'],
                        width: 50.w,
                        height: 22.h,
                      ),
                      Icon(
                        isSelected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: isSelected
                            ? const Color(0xffff7000)
                            : Colors.white,
                        size: 24.sp,
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        card['name'],
                        style: font16w400.copyWith(color: Colors.white),
                      ),
                      AppText(
                        card['expiry'],
                        style: font16w400.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 6.h),
                        child: AppText(
                          '****  ****  ****  ',
                          style: font18w400.copyWith(color: Colors.white),
                          letterSpacing: 2,
                        ),
                      ),
                      AppText(
                        card['number'],
                        style: font18w400.copyWith(color: Colors.white),
                        letterSpacing: 2,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        SizedBox(height: 16.h),
        ButtonLeftIcon.icon(
          width: double.infinity,
          borderColor: const Color(0XFF8A8A8A),
          onPressed: () {
            GoRouter.of(context).push(Routes.addNewCardScreen);
          },
          text: S().addNewCard,
          textColor: const Color(0XFF8A8A8A),
          textSize: 14.sp,
          textWeight: FontWeight.w400,
          color: Colors.white,
          height: 48.h,
          child: Padding(
            padding: EdgeInsets.only(bottom: 4.h),
            child: Icon(Icons.add, color: const Color(0XFF8A8A8A), size: 16.sp),
          ),
        ),
        SizedBox(height: 32.h),
        AppButton(
          text: S().confirm,
          onPressed: () {
            DepositSuccessfulSheet.depositSuccessfulSheet(context: context);
          },
          color: const Color(0xffFF7000),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}
