import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/data/manager/profile_setup_data_manager.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/main_steps_widget.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/personal_info_under.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_data_sheet.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class PersonalInformationBodyScreen extends StatefulWidget {
  const PersonalInformationBodyScreen({super.key});

  @override
  State<PersonalInformationBodyScreen> createState() =>
      _PersonalInformationBodyScreenState();
}

class _PersonalInformationBodyScreenState
    extends State<PersonalInformationBodyScreen> {
  DateTime? _selectedDate;
  final _dateFormat = DateFormat('yyyy-MM-dd');
  final _dataManager = ProfileSetupDataManager();

  Future<void> _pickDate() async {
    await ShowDataSheet.showDatePickerSheet(
      context: context,
      initialDate: _selectedDate ?? DateTime(2000),
      onDateSelected: (DateTime pickedDate) {
        setState(() {
          _selectedDate = pickedDate;
        });
        // Store the date in the data manager
        _dataManager.updateDateOfBirth(
          _dateFormat.format(pickedDate),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.w),
                child: AppText(S().regulationMessage),
              ),
              SizedBox(height: 24.h),

              const MainStepsWidget(),
              const Divider(color: Colors.grey, thickness: 0.4),
              SizedBox(height: 24.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: AppText(S().dob, style: font18w500),
              ),
              SizedBox(height: 8.h),

              GestureDetector(
                onTap: _pickDate,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Container(
                    height: 54.h,
                    decoration: BoxDecoration(
                      color: const Color(0x1A3D3C38),
                      border: Border.all(
                        color: Colors.grey.shade400,
                        width: 1.1,
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _selectedDate != null
                              ? _dateFormat.format(_selectedDate!)
                              : 'YYYY-MM-DD',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black87,
                          ),
                        ),
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 20.sp,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        PersonalInfoUnder(
          onPressed: () {
            GoRouter.of(
              context,
            ).push(Routes.personalInformationInfoScreen);
          },
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}
