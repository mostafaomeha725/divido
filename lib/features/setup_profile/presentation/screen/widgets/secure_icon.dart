import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_secure_sheet.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SecureIcon extends StatelessWidget {
  const SecureIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36.h,
      child: TextButton.icon(
        onPressed: () {
          ShowSecureSheet.showSecureSheet(context: context);
        },
        icon: Icon(Icons.lock, size: 16.sp, color: const Color(0xffc9c27c)),
        label: AppText(
          alignment: AlignmentDirectional.center,
          S().secure,
          style: font16w700.copyWith(color: const Color(0xffDFB400)),
        ),
        style: TextButton.styleFrom(
          backgroundColor: const Color(0xfffff4c7),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
            side: const BorderSide(color: Color(0xffdfb400), width: 1),
          ),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: Size(0.w, 0.h),
        ),
      ),
    );
  }
}
