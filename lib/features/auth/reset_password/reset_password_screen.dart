import 'package:divido/features/auth/reset_password/model/reset_password_args.dart';
import 'package:divido/features/auth/widgets/back_widget.dart';
import 'package:divido/features/auth/widgets/reset_password_screen_body.dart';
import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget {
  final ResetPasswordArgs? args;

  const ResetPasswordScreen({super.key, this.args});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: BackWidget(),
      ),
      body: ResetPasswordScreenBody(args: args),
    );
  }
}
