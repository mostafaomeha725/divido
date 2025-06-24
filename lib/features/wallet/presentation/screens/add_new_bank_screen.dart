import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/add_new_bank_screen_body.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class AddNewBankScreen extends StatelessWidget {
  const AddNewBankScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(text: S().addNewBank, iswidget: false),
      ),
      body: AddNewBankScreenBody(),
    );
  }
}
