import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/utils/safe_print.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/referral/cubit/referral_stats_cubit.dart';
import 'package:divido/features/referral/widgets/referral_stats..dart';
import 'package:divido/features/referral/widgets/referral_steps.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/refer_and_earn_card.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

class ReferralsScreenBody extends StatelessWidget {
  const ReferralsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReferralStatsCubit, ReferralStatsState>(
      builder: (context, state) {
        if (state is ReferralStatsLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is ReferralStatsFailure) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(22.w),
              child: Text(state.message),
            ),
          );
        }
        final data = state is ReferralStatsSuccess ? state.data : null;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 30.h),
                AbsorbPointer(
                  child: const ReferAndEarnCard(showReferNowButton: false),
                ),
                SizedBox(height: 30.h),
                AppText(
                  S().yourReferralStats,
                  style: font16w600.copyWith(fontSize: 16.sp),
                  alignment: AlignmentDirectional.center,
                ),
                ReferralStats(
                  friendsJoined: data?.friendsJoined ?? 0,
                  friendsInvested: data?.friendsInvested ?? 0,
                ),
                SizedBox(height: 30.h),
                ReferralSteps(
                  steps: data?.program.steps ?? [],
                  note: data?.program.note,
                ),
                SizedBox(height: 60.h),
                ButtonLeftIcon.icon(
                  width: double.infinity,
                  color: const Color(0xffFF7000),
                  text: S().shareLink,
                  textSize: 16.sp,
                  textWeight: FontWeight.w400,
                  onPressed: () {
                    final link = data?.referralLink ?? '';

                    safePrint('link: $link');

                    SharePlus.instance.share(
                      ShareParams(
                        text: link.isNotEmpty
                            ? link
                            : 'https://divido.app/invite',
                      ),
                    );
                  },
                  child: Icon(Icons.ios_share, size: 22.sp),
                ),
                SizedBox(height: 30.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
