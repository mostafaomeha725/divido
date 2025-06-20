import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/features/contact_support/presentation/screens/widgets/bottom_option_chat.dart';
import 'package:divido/features/contact_support/presentation/screens/widgets/card_message_support.dart';
import 'package:divido/features/contact_support/presentation/screens/widgets/card_message_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatWithSupportScreenBody extends StatelessWidget {
  const ChatWithSupportScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.all(16.r),
            children: [
              CardMessageSupport(
                message:
                    'Welcome to Divido Support. Click the button below to get started.',
                time: "12:00 pm",
              ),
              SizedBox(height: 8.h),
              AppButton(
                text: "Arabic",
                onPressed: () {},
                margin: EdgeInsets.only(left: 290.w),
                color: const Color(0xffFF7000),
                height: 40.h,
                textSize: 14.sp,
                textWeight: FontWeight.w500,
              ),
              SizedBox(height: 8.h),
              CardMessageSupport(
                message: '"مرحباً بك، كيف يمكننا مساعدتك اليوم؟"',
                time: "12:00 pm",
              ),
              CardMessageUser(
                message: '"مرحباً بك، كيف يمكننا مساعدتك اليوم؟"',
                time: "12:00 pm",
              ),
            ],
          ),
        ),
        const BottomOptionChat(),
      ],
    );
  }
}
