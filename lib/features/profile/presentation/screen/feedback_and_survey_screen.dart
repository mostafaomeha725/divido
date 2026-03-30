import 'package:divido/core/di/services_locator.dart';
import 'package:divido/features/profile/presentation/cubits/account_info/account_info_cubit.dart';
import 'package:divido/features/profile/presentation/widgets/feedback_and_survey_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeedbackAndSurveyScreen extends StatelessWidget {
  const FeedbackAndSurveyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AccountInfoCubit>()..getAccountInfo(),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: AppbarProfile(text: S().feedbackSurvey, iswidget: false),
        ),
        body: const FeedbackAndSurveyScreenBody(),
      ),
    );
  }
}
