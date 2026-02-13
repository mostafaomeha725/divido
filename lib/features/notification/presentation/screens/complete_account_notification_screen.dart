import 'package:divido/features/notification/presentation/screens/widgets/complete_account_notification_screen_body.dart';
import 'package:divido/features/profile/data/model/account_info_response.dart';
import 'package:flutter/material.dart';

class CompleteAccountNotificationScreen extends StatelessWidget {
  const CompleteAccountNotificationScreen({
    super.key,
    required this.setupSteps,
  });

  final SetupSteps setupSteps;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CompleteAccountNotificationScreenBody(
        setupSteps: setupSteps,
      ),
    );
  }
}
