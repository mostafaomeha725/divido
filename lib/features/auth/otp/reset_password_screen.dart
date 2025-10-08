import 'package:divido/features/auth/widgets/back_widget.dart';
import 'package:divido/features/auth/widgets/reset_password_screen_body.dart';
import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: BackWidget()),
      body: ResetPasswordScreenBody(),
    );
  }
}
