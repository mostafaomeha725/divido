import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/data/manager/profile_setup_data_manager.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptionBox extends StatefulWidget {
  const OptionBox({super.key});

  @override
  State<OptionBox> createState() => _OptionBoxState();
}

class _OptionBoxState extends State<OptionBox> {
  String selectedStatus = S().employed;
  final _dataManager = ProfileSetupDataManager();

  final List<String> statuses = [
    S().employed,
    S().retired,
    S().student,
    S().selfEmployed,
  ];

  @override
  void initState() {
    super.initState();
    _dataManager.updateJobStatus('employed');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: statuses.map((status) {
          final bool isSelected = status == selectedStatus;

          Color backgroundColor = Colors.white;
          Color borderColor = Colors.black54;
          Widget? innerCircle;

          if (isSelected) {
            innerCircle = Center(
              child: Container(
                width: 10.w,
                height: 10.h,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffFF7000),
                ),
              ),
            );
            borderColor = const Color(0xffFF7000);
            backgroundColor = const Color(0xFFFFF4EB);
          }

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedStatus = status;
              });
              // Store the job status in the data manager
              _dataManager.updateJobStatus(status);
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 8.h),
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 20.h,
              ),
              decoration: BoxDecoration(
                color: backgroundColor,
                border: Border.all(color: borderColor, width: 1.5.w),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    status,
                    style: font18w500.copyWith(
                      fontSize: 18.sp,
                      color: Colors.black,
                    ),
                  ),
                  Container(
                    width: 22.w,
                    height: 22.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: borderColor,
                        width: 2.w,
                      ),
                    ),
                    child: innerCircle,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
