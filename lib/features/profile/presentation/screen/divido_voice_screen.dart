import 'package:divido/core/di/services_locator.dart';
import 'package:divido/features/profile/presentation/cubits/divido_voice/divido_voice_cubit.dart';
import 'package:divido/features/profile/presentation/widgets/divido_voice_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DividoVoiceScreen extends StatelessWidget {
  const DividoVoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DividoVoiceCubit>()..fetchDividoVoices(),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: AppbarProfile(text: S().dividoVoices, iswidget: false),
        ),
        body: const DividoVoiceScreenBody(),
      ),
    );
  }
}
