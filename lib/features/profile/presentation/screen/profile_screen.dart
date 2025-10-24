import 'package:divido/core/di/services_locator.dart';
import 'package:divido/features/profile/presentation/cubits/account_info/account_info_cubit.dart';
import 'package:divido/features/profile/presentation/widgets/profile_tab_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AccountInfoCubit>()..getAccountInfo(),
      child: ProfileTabSection(),
    );
  }
}
