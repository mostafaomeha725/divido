import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/add_new_card_screen_body.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class AddNewCardScreen extends StatelessWidget {
  const AddNewCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(text: S().addNewCard, iswidget: false),
      ),
      body: AddNewCardScreenBody(),
    );
  }
}
