import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/help_icon.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AppbarProfile extends StatelessWidget {
  const AppbarProfile({
    super.key,
    this.istrue = true,
    this.text,
    this.iswidget = true,
  });
  final bool istrue;
  final String? text;
  final bool iswidget;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop();
                },
                child: Padding(
                  padding: EdgeInsets.only(bottom: 4.w),
                  child: AppSVG(
                    assetName: Directionality.of(context) == TextDirection.rtl
                        ? Assets.arrowRight
                        : Assets.chevronLeft,
                    width: 24.w,
                    height: 24.h,
                  ),
                ),
              ),
              SizedBox(width: 22.w),
              AppText(text ?? S().setupProfileTitle, style: font18w700),
            ],
          ),
          if (iswidget)
            if (istrue) const HelpIcon(),
          if (!istrue) Icon(Icons.done_all),
        ],
      ),
    );
  }
}
