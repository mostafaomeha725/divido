import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/cubits/account_info/account_info_cubit.dart';
import 'package:divido/features/profile/presentation/screen/remove_account_request_sheet_screen.dart';
import 'package:divido/features/profile/presentation/widgets/profile_details_card.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountInfoScreenBody extends StatelessWidget {
  const AccountInfoScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountInfoCubit, AccountInfoState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 32.h),
              AppText(S().profileDetails, style: font18w700),
              SizedBox(height: 10.h),
              ProfileDetailsCard(
                accountInfo: state is AccountInfoSuccess
                    ? state.accountInfo
                    : null,
              ),
              const Spacer(),
              ButtonLeftIcon.icon(
                width: double.infinity,
                textColor: const Color(0xffFB4E4E),
                borderColor: const Color(0xffD3D3D3),
                text: S().deleteMyAccount,
                textSize: 14.sp,
                textWeight: FontWeight.w400,
                onPressed: () {
                  RemoveAccountRequestSheetScreen.removeAccountRequestSheetScreen(
                    context: context,
                  );
                },
                child: Icon(
                  Icons.delete_outline,
                  color: const Color(0xffFF6567),
                  size: 20.sp,
                ),
              ),
              SizedBox(height: 32.h),
            ],
          ),
        );
      },
    );
  }
}
