import 'package:divido/core/theme/styles.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectOptionChat extends StatefulWidget {
  const SelectOptionChat({super.key});

  @override
  State<SelectOptionChat> createState() => _SelectOptionChatState();
}

class _SelectOptionChatState extends State<SelectOptionChat> {
  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.w),
      child: Row(
        children: [
          Expanded(child: SizedBox()),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  selectedIndex = 0;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedIndex == 0
                    ? const Color(0xffFF7000)
                    : Colors.white,
                foregroundColor: selectedIndex == 0
                    ? Colors.white
                    : Colors.black,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                side: BorderSide(color: const Color(0xffFF7000), width: 1.w),
              ),
              child: Text(S().existingUser, style: font14w700),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  selectedIndex = 1;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedIndex == 1
                    ? const Color(0xffFF7000)
                    : Colors.white,
                foregroundColor: selectedIndex == 1
                    ? Colors.white
                    : Colors.black,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                side: BorderSide(color: const Color(0xffFF7000), width: 1.w),
              ),
              child: Text(S().newUser, style: font14w700),
            ),
          ),
        ],
      ),
    );
  }
}
