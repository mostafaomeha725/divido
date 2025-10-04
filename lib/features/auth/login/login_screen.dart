import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/features/auth/login/cubit/login_cubit.dart';
import 'package:divido/features/auth/presentation/screen/widgets/back_widget.dart';
import 'package:divido/features/auth/presentation/screen/widgets/login_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: BackWidget(),
      ),
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            context.go(Routes.mainNavigationScreen);
          }
        },
        child: LoginScreenBody(),
      ),
    );
  }
}
