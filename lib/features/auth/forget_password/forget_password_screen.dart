import 'package:divido/features/auth/widgets/back_widget.dart';
import 'package:divido/features/auth/widgets/forget_password_screen_body.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: BackWidget(),
      ),
      body: ForgetPasswordScreenBody(),
    );
  }
}
