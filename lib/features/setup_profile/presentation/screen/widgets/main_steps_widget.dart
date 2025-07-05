import 'package:divido/features/setup_profile/presentation/screen/widgets/step_indicator.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainStepsWidget extends StatelessWidget {
  const MainStepsWidget({
    super.key,
    this.progressone,
    this.progresstwo,
    this.progressthree,
  });
  final double? progressone;
  final double? progresstwo;
  final double? progressthree;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: StepIndicator(
              label: S().info,
              icon: Icons.supervised_user_circle,
              progress: progressone ?? 0,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: StepIndicator(
              label: S().verification,
              icon: Icons.fingerprint,
              progress: progresstwo ?? 0,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: StepIndicator(
              label: S().agreement,
              icon: Icons.file_copy_outlined,
              progress: progressthree ?? 0,
            ),
          ),
        ],
      ),
    );
  }
}
