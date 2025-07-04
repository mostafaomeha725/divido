import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShowCustomBottomSheet {
  static Future<void> showCustomBottomSheet({
    required BuildContext context,
    required Widget widgets,
    required VoidCallback onPressed,
    Color? barrierColor,
    required double height,
    String? doneText,
    Color? doneColor,
  }) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      barrierColor: barrierColor,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (BuildContext context) {
        return SizedBox(
          height: height,
          child: Column(
            children: [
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
              Expanded(child: widgets),
            ],
          ),
        );
      },
    );
  }
}
