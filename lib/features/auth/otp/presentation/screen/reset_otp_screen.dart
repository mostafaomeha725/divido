import 'package:divido/features/auth/presentation/screen/widgets/back_widget.dart';
import 'package:divido/features/auth/otp/presentation/screen/widgets/reset_otp_screen_body.dart';
import 'package:flutter/material.dart';

class ResetOtpScreen extends StatelessWidget {
  const ResetOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: BackWidget()),
      body: ResetOtpScreenBody(),
    );
  }
}
