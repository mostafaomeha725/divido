import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:flutter/material.dart';

import 'widgets/personal_information_verification_passport_screen_body.dart';

class PersonalInformationVerificationPassportScreen extends StatelessWidget {
  const PersonalInformationVerificationPassportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: AppbarProfile()),
      body: const SafeArea(
        child: PersonalInformationVerificationPassportScreenBody(),
      ),
    );
  }
}
