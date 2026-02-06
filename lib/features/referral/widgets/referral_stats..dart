import 'package:divido/features/rewards/presentation/screen/widgets/build_stat_column.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReferralStats extends StatelessWidget {
  const ReferralStats({
    super.key,
    this.friendsJoined = 0,
    this.friendsInvested = 0,
  });

  final int friendsJoined;
  final int friendsInvested;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: IntrinsicHeight(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            BuildStatColumn(
              title: S().friendsJoined,
              value: friendsJoined.toString(),
            ),
            VerticalDivider(
              color: Colors.grey.shade400,
              thickness: 1.w,
              width: 32.w,
            ),
            BuildStatColumn(
              title: S().friendsInvested,
              value: friendsInvested.toString(),
            ),
          ],
        ),
      ),
    );
  }
}
