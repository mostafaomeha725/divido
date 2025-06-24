import 'package:divido/features/auth/presentation/screen/widgets/back_widget.dart';
import 'package:divido/features/auth/presentation/screen/widgets/otp_screen_body.dart';

import 'package:divido/features/otp/presentation/screen/widgets/otp_screen_body.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: BackWidget()),
      body: OtpScreenBody(),
    );
  }
}
