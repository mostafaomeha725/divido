import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/action_item.dart';
import 'package:flutter/material.dart';

class GroupActionList extends StatelessWidget {
  const GroupActionList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ActionItem(
            text: 'Add to Reading List',
            assetName: Assets.readingList,
          ),
          Divider(height: 1, color: Colors.grey.withOpacity(0.5)),
          ActionItem(text: 'Add Bookmark', assetName: Assets.bookmark),
        ],
      ),
    );
  }
}
