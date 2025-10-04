import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextProfileCompleteCard extends StatefulWidget {
  const TextProfileCompleteCard({super.key});

  @override
  State<TextProfileCompleteCard> createState() =>
      _TextProfileCompleteCardState();
}

class _TextProfileCompleteCardState extends State<TextProfileCompleteCard> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(S.of(context).almostThere, style: font18w700),
          SizedBox(height: 4.h),
          AppText(
            S.of(context).completeProfile,
            overflow: TextOverflow.visible,
            style: font12w400.copyWith(color: const Color(0xff282828)),
          ),
        ],
      ),
    );
  }
}
