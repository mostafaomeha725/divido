import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/profile/presentation/screen/update_info_request_sheet_screen.dart';
import 'package:divido/features/profile/presentation/screen/widgets/profile_row_details.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileDetailsCard extends StatelessWidget {
  const ProfileDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          width: 1.w,
          color: const Color.fromRGBO(102, 102, 102, 0.1),
        ),
      ),
      child: Column(
        children: [
          ProfileRowDetails(
            icon: Assets.emailAddress,
            title: S().emailAddress,
            value: 'kerooadel5@gmail.com',
            onTap: () {
              UpdateInfoRequestSheetScreen.updateInfoRequestSheetScreen(
                context: context,
              );
            },
          ),
          ProfileRowDetails(
            icon: Assets.hugeiconsCall,
            title: S().mobileNumber,
            value: '01289022985',
            onTap: () {
              UpdateInfoRequestSheetScreen.updateInfoRequestSheetScreen(
                context: context,
              );
            },
          ),
          ProfileRowDetails(
            icon: Assets.calendar,
            title: S().dob,
            value: '16/7/2000',
            onTap: () {
              UpdateInfoRequestSheetScreen.updateInfoRequestSheetScreen(
                context: context,
              );
            },
          ),
          ProfileRowDetails(
            icon: Assets.hugeiconsPermanentJob,
            title: S().occupation,
            value: S().employe,
            onTap: () {
              UpdateInfoRequestSheetScreen.updateInfoRequestSheetScreen(
                context: context,
              );
            },
          ),
        ],
      ),
    );
  }
}
