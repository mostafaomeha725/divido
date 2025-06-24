import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_profile.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/secure_icon.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PersonalInfoUnder extends StatelessWidget {
  const PersonalInfoUnder({
    super.key,
    this.isSkip = true,
    required this.onPressed,
  });

  final bool isSkip;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SecureIcon(),
              SizedBox(height: 16.h),
              Row(
                children: [
                  if (isSkip)
                    AppText(
                      S().continueLater,
                      style: font12w400.copyWith(fontSize: 12.sp),
                    ),
                  SizedBox(width: 4.w),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size(0.w, 0.h),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: AppText(
                      S().skip,
                      style: font12w400.copyWith(
                        fontSize: 12.sp,
                        color: Colors.orange,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.orange,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          ButtonProfile(onPressed: onPressed),
        ],
      ),
    );
  }
}
