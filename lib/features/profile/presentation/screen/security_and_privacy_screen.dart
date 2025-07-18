import 'package:divido/features/profile/presentation/screen/widgets/security_and_privacy_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class SecurityAndPrivacyScreen extends StatelessWidget {
  const SecurityAndPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(text: S().securityPrivacy, iswidget: false),
      ),
      body: SecurityAndPrivacyScreenBody(),
    );
  }
}
