import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/screens/widgets/home_progress_background_painter.dart';
import 'package:divido/features/home/presentation/screens/widgets/text_profile_complete_card.dart';
import 'package:divido/features/profile/data/model/account_info_response.dart';
import 'package:divido/features/profile/presentation/cubits/account_info/account_info_cubit.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProfileCompletionCard extends StatefulWidget {
  const ProfileCompletionCard({super.key});

  @override
  State<ProfileCompletionCard> createState() =>
      _ProfileCompletionCardState();
}

class _ProfileCompletionCardState
    extends State<ProfileCompletionCard> {
  final int totalSteps = 4;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountInfoCubit, AccountInfoState>(
      buildWhen: (previous, current) => current is AccountInfoSuccess,
      builder: (context, state) {
        if (state is AccountInfoSuccess &&
            isProfileNotCompleted(state.accountInfo)) {
          return Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Color(0xfffff1e6),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 100.w,
                  height: 100.w,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: Size(75.w, 75.w),
                        painter: HomeProgressBackgroundPainter(),
                      ),
                      CustomPaint(
                        size: Size(75.w, 75.w),
                        painter: HomeProgressPainter(
                          getCompletedProfileCurrentStep(
                                state.accountInfo,
                              ) /
                              totalSteps,
                        ),
                      ),

                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FittedBox(
                            child: AppText(
                              "${getCompletedProfileCurrentStep(state.accountInfo)}/$totalSteps",
                              alignment: AlignmentDirectional.center,
                              style: font22w700.copyWith(
                                color: const Color(0xffFF7000),
                              ),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          FittedBox(
                            child: AppText(
                              S.of(context).complete,
                              alignment: AlignmentDirectional.center,
                              style: font10w400.copyWith(
                                color: const Color(0xffFF7000),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16.w),
                TextProfileCompleteCard(),
                SizedBox(width: 8.w),
                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).push(
                      Routes.completeAccountNotificationsScreen,
                      extra: state.accountInfo.setupSteps,
                    );
                  },
                  child: Container(
                    width: 36.w,
                    height: 36.w,
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 16.sp,
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  bool isProfileNotCompleted(AccountInfoData accountInfo) {
    return accountInfo.setupSteps.register == false ||
        accountInfo.setupSteps.completeData == false ||
        accountInfo.setupSteps.verification == false ||
        accountInfo.setupSteps.termsAndConditions == false;
  }

  int getCompletedProfileCurrentStep(AccountInfoData accountInfo) {
    int steps = 0;
    if (accountInfo.setupSteps.register == true) {
      steps++;
    }
    if (accountInfo.setupSteps.completeData == true) {
      steps++;
    }
    if (accountInfo.setupSteps.verification == true) {
      steps++;
    }
    if (accountInfo.setupSteps.termsAndConditions == true) {
      steps++;
    }
    return steps;
  }
}
