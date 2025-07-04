import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/personal_information_verification_front_id_screen_body.dart';
import 'package:flutter/material.dart';

class PersonalInformationVerificationFrontIdScreen extends StatelessWidget {
  const PersonalInformationVerificationFrontIdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: AppbarProfile()),
      body: const SafeArea(
        child: PersonalInformationVerificationFrontIdScreenBody(),
      ),
    );
  }
}
