import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HaveAnyQuestion extends StatelessWidget {
  const HaveAnyQuestion({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppSVG(assetName: Assets.imageProfile),
        SizedBox(width: 28.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(S().haveQuestions, style: font14w700),
            SizedBox(height: 14.h),
            AppText(
              S().speakExpert,
              style: font14w700.copyWith(color: Color(0xff8A8A8A)),
            ),
          ],
        ),
      ],
    );
  }
}
