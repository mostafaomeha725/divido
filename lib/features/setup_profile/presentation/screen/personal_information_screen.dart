import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/personal_information_body_screen.dart';
import 'package:flutter/material.dart';

class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(),
      ),
      body: const SafeArea(child: PersonalInformationBodyScreen()),
    );
  }
}
