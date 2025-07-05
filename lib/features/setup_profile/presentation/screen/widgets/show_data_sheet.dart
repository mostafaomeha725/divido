import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ShowDataSheet {
  static Future<void> showDatePickerSheet({
    required BuildContext context,
    required DateTime initialDate,
    required Function(DateTime) onDateSelected,
  }) async {
    DateTime tempPickedDate = initialDate;

    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: SizedBox(
        height: 420.h,
        child: CupertinoDatePicker(
          mode: CupertinoDatePickerMode.date,
          initialDateTime: initialDate,
          minimumDate: DateTime(1900),
          maximumDate: DateTime.now(),
          onDateTimeChanged: (DateTime newDate) {
            tempPickedDate = newDate;
          },
        ),
      ),
      onPressed: () {
        onDateSelected(tempPickedDate);
        GoRouter.of(context).pop();
      },
    );
  }
}
