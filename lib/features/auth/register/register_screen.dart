import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/features/auth/otp/model/otp_args.dart';
import 'package:divido/features/auth/register/cubit/register_cubit.dart';
import 'package:divido/features/auth/widgets/back_widget.dart';
import 'package:divido/features/auth/widgets/register_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: BackWidget(),
      ),
      body: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) async {
          if (state is RegisterSuccess) {
            // The phone number will be passed through the state

            if (context.mounted) {
              final token =
                  await context.push(
                        Routes.otpScreen,
                        extra: OtpArgs(
                          phoneNumber: state.phoneNumber,
                          countryCode: state.countryCode,
                          otpType: 'register',
                        ),
                      )
                      as String? ??
                  '';

              if (context.mounted && token.isNotEmpty) {
                context.go(Routes.personalInformationScreen);
              }
            }
          }
        },
        child: RegisterScreenBody(),
      ),
    );
  }
}
