import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/action_item.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GroupActionList extends StatelessWidget {
  const GroupActionList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          ActionItem(text: S().addToReadingList, assetName: Assets.readingList),
          // ignore: deprecated_member_use
          Divider(height: 1.h, color: Colors.grey.withOpacity(0.5)),
          ActionItem(text: S().addBookmark, assetName: Assets.bookmark),
        ],
      ),
    );
  }
}
