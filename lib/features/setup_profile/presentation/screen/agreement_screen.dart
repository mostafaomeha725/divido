import 'package:divido/features/setup_profile/presentation/screen/widgets/agreement_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:flutter/material.dart';

class AgreementScreen extends StatelessWidget {
  const AgreementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: AppbarProfile()),
      body: const SafeArea(child: AgreementScreenBody()),
    );
  }
}
