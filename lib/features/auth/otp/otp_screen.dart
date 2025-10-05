import 'package:divido/features/auth/otp/model/otp_args.dart';
import 'package:divido/features/auth/otp/widgets/otp_screen_body.dart';
import 'package:divido/features/auth/presentation/screen/widgets/back_widget.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatelessWidget {
  final OtpArgs args;

  const OtpScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: BackWidget(),
      ),
      body: OtpScreenBody(args: args),
    );
  }
}
