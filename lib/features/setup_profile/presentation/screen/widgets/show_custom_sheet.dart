import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShowCustomBottomSheet {
  static Future<void> showCustomBottomSheet({
    required BuildContext context,
    required Widget widgets,
    VoidCallback? onPressed,
    Color? barrierColor,
    String? doneText,
    Color? doneColor,
    double? height,
  }) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      barrierColor: barrierColor,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20.r),
        ),
      ),
      builder: (BuildContext context) {
        Widget content = Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onPressed != null)
              Padding(
                padding: EdgeInsets.only(right: 16.w, top: 8.h),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: onPressed,
                    child: Text(
                      doneText ?? S().done,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: doneColor ?? Colors.blue,
                      ),
                    ),
                  ),
                ),
              ),
            widgets,
          ],
        );

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: height != null
              ? SizedBox(height: height, child: content)
              : content,
        );
      },
    );
  }
}
