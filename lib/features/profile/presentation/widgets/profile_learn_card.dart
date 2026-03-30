import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/data/model/account_info_response.dart';
import 'package:divido/features/profile/presentation/cubits/account_info/account_info_cubit.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProfileLearnsCard extends StatelessWidget {
  const ProfileLearnsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(Routes.learnWithDividoScreen);
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 22.w),
        decoration: BoxDecoration(
          color: const Color(0xffFF7000),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppSVG(
                  assetName: Assets.learnwithdivido,
                  width: 44.w,
                  height: 36.h,
                ),

                SizedBox(width: 16.w),

                Expanded(
                  child: AppText(
                    S.of(context).learnWithDivido,
                    style: font16w600.copyWith(color: Colors.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                Icon(Icons.chevron_right, color: Colors.white, size: 26.sp),
              ],
            ),

            SizedBox(height: 12.h),

            BlocBuilder<AccountInfoCubit, AccountInfoState>(
              builder: (context, state) {
                final AccountLessons lessons = state is AccountInfoSuccess
                    ? state.accountInfo.lessons
                    : const AccountLessons();
                final int total = lessons.total < 0 ? 0 : lessons.total;
                final int completedForBar =
                    total > 0 ? lessons.completed.clamp(0, total) : 0;

                return Row(
                  children: [
                    Expanded(
                      child: AppText(
                        S.of(context).lessonsCompletedProgress(
                              lessons.completed,
                              lessons.total,
                            ),
                        style: font12w400.copyWith(color: Colors.white),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    SizedBox(width: 8.w),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(total, (index) {
                        final bool isCompleted = index < completedForBar;

                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 3.w),
                          width: 14.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            color: isCompleted
                                // ignore: deprecated_member_use
                                ? Colors.white.withOpacity(0.3)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                        );
                      }),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
