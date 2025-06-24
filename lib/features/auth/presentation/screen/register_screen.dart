import 'package:divido/features/auth/presentation/screen/widgets/back_widget.dart';
import 'package:divido/features/auth/presentation/screen/widgets/register_screen_body.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: BackWidget()),
      body: RegisterScreenBody(),
    );
  }
}
