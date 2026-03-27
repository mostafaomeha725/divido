import 'package:divido/features/setup_profile/presentation/screen/widgets/custom_check_box_tile.dart';
import 'package:flutter/material.dart';
import 'package:divido/generated/l10n.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AgreeAndCondition extends StatefulWidget {
  final ValueChanged<bool> onStatusChanged;

  const AgreeAndCondition({super.key, required this.onStatusChanged});

  @override
  State<AgreeAndCondition> createState() => _AgreeAndConditionState();
}

class _AgreeAndConditionState extends State<AgreeAndCondition> {
  List<bool> isChecked = [true, false, false, false];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onStatusChanged(isChecked.every((e) => e));
    });
  }

  void _updateCheck(int index, bool val) {
    setState(() {
      isChecked[index] = val;
    });

    widget.onStatusChanged(isChecked.every((e) => e));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          CustomCheckboxTile(
            value: isChecked[0],
            onChanged: (val) => _updateCheck(0, val),
            content: RichText(
              text: TextSpan(
                style: font14w400.copyWith(
                  fontSize: 14.sp,
                  color: Colors.black,
                  height: 1.4,
                ),
                children: [
                  TextSpan(text: '${S().agreeTo} '),
                  TextSpan(
                    text: S().termsAndConditions,
                    style: TextStyle(
                      color: const Color(0xffFF7000),
                      fontFamily: 'Poppins',

                      decoration: TextDecoration.underline,
                      decorationThickness: 2.h,
                    ),
                  ),
                  TextSpan(text: ' ${S().termsUsageNotice}'),
                ],
              ),
            ),
          ),
          // ignore: deprecated_member_use
          Divider(thickness: 0.2.h, color: Colors.grey.withOpacity(0.4)),
          CustomCheckboxTile(
            value: isChecked[1],
            onChanged: (val) => _updateCheck(1, val),
            content: RichText(
              text: TextSpan(
                style: font14w400.copyWith(
                  fontSize: 14.sp,
                  color: Colors.black,
                  height: 1.4,
                ),
                children: [
                  TextSpan(text: '${S().dataPolicyPrefix} '),
                  TextSpan(
                    text: S().privacyPolicy,
                    style: TextStyle(
                      color: const Color(0xffFF7000),
                      fontFamily: 'Poppins',

                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // ignore: deprecated_member_use
          Divider(thickness: 0.2.h, color: Colors.grey.withOpacity(0.4)),
          CustomCheckboxTile(
            value: isChecked[2],
            onChanged: (val) => _updateCheck(2, val),
            content: RichText(
              text: TextSpan(
                style: font14w400.copyWith(
                  fontSize: 14.sp,
                  color: Colors.black,
                  height: 1.4,
                ),
                children: [TextSpan(text: '${S().agreementUpdates} ')],
              ),
            ),
          ),
          // ignore: deprecated_member_use
          Divider(thickness: 0.2.h, color: Colors.grey.withOpacity(0.4)),
          CustomCheckboxTile(
            value: isChecked[3],
            onChanged: (val) => _updateCheck(3, val),
            content: RichText(
              text: TextSpan(
                style: font14w400.copyWith(
                  fontSize: 14.sp,
                  color: Colors.black,
                  height: 1.4,
                ),
                children: [TextSpan(text: '${S().shareholderStatement} ')],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
