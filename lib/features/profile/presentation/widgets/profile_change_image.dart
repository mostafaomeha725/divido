import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/cubits/account_info/account_info_cubit.dart';
import 'package:divido/features/profile/presentation/widgets/profile_level_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileChangeImage extends StatelessWidget {
  const ProfileChangeImage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountInfoCubit, AccountInfoState>(
      buildWhen: (previous, current) => current is AccountInfoSuccess,
      builder: (context, state) {
        return Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 48.r,
                  backgroundImage: const AssetImage(''),
                ),
                Positioned(
                  bottom: 4.h,
                  right: 0.w,
                  child: CircleAvatar(
                    radius: 16.r,
                    backgroundColor: Colors.orange,
                    child: Icon(
                      Icons.edit,
                      size: 20.sp,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            AppText(
              state is AccountInfoSuccess
                  ? state.accountInfo.fullName
                  : 'Username',
              style: font22w700.copyWith(fontSize: 22.sp),
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 4.h),
            AppText(
              state is AccountInfoSuccess
                  ? state.accountInfo.email
                  : 'example@email.com',
              style: font14w400.copyWith(
                fontSize: 14.sp,
                color: const Color(0xff8083A3),
              ),
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 8.h),
            ProfileLevelCard(),
          ],
        );
      },
    );
  }
}
