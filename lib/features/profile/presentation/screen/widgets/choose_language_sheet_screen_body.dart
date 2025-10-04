import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/screen/widgets/option_box_language.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseLanguageSheetScreenBody extends StatelessWidget {
  const ChooseLanguageSheetScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppText(
          S().language,
          style: font18w700,
          textPadding: EdgeInsets.symmetric(horizontal: 22.w),
        ),
        SizedBox(height: 16.h),
        const OptionBoxLanguage(),
        SizedBox(height: 72.h),
      ],
    );
  }
}
