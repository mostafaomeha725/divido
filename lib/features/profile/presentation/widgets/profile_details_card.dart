import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/profile/data/model/account_info_response.dart';
import 'package:divido/features/profile/presentation/screen/update_info_request_sheet_screen.dart';
import 'package:divido/features/profile/presentation/widgets/profile_row_details.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileDetailsCard extends StatelessWidget {
  final AccountInfoData? accountInfo;

  const ProfileDetailsCard({super.key, this.accountInfo});

  String _formatDateOfBirth(String? dateOfBirth) {
    if (dateOfBirth == null || dateOfBirth.isEmpty) return '';
    try {
      final date = DateTime.parse(dateOfBirth);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateOfBirth;
    }
  }

  String _formatJobStatus(String? jobStatus) {
    if (jobStatus == null || jobStatus.isEmpty) return '';
    switch (jobStatus.toLowerCase()) {
      case 'employed':
        return S().employe;
      case 'unemployed':
        return 'Unemployed';
      case 'student':
        return 'Student';
      default:
        return jobStatus;
    }
  }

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
            value: accountInfo?.email ?? 'example@email.com',
            onTap: () {
              UpdateInfoRequestSheetScreen.updateInfoRequestSheetScreen(
                context: context,
              );
            },
          ),
          ProfileRowDetails(
            icon: Assets.hugeiconsCall,
            title: S().mobileNumber,
            value: accountInfo != null
                ? '${accountInfo!.countryCode}${accountInfo!.phoneNumber}'
                : '+0123456789',
            onTap: () {
              UpdateInfoRequestSheetScreen.updateInfoRequestSheetScreen(
                context: context,
              );
            },
          ),
          ProfileRowDetails(
            icon: Assets.calendar,
            title: S().dob,
            value: _formatDateOfBirth(accountInfo?.dateOfBirth),
            onTap: () {
              UpdateInfoRequestSheetScreen.updateInfoRequestSheetScreen(
                context: context,
              );
            },
          ),
          ProfileRowDetails(
            icon: Assets.hugeiconsPermanentJob,
            title: S().occupation,
            value: _formatJobStatus(accountInfo?.jobStatus),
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
