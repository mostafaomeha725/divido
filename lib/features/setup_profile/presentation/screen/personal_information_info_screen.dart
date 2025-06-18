import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/personal_information_info_screen_body.dart';
import 'package:flutter/material.dart';

class PersonalInformationInfoScreen extends StatelessWidget {
  const PersonalInformationInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: AppbarProfile()),
      body: const SafeArea(child: PersonalInformationInfoScreenBody()),
    );
  }
}
