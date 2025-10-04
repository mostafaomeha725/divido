import 'package:divido/features/auth/otp/presentation/screen/widgets/otp_screen_body.dart';
import 'package:divido/features/auth/presentation/screen/widgets/back_widget.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatelessWidget {
  final String phoneNumber;

  const OtpScreen({super.key, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: BackWidget(),
      ),
      body: OtpScreenBody(phoneNumber: phoneNumber),
    );
  }
}
