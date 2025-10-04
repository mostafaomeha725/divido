import 'package:divido/features/profile/presentation/screen/widgets/account_info_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class AccountInfoScreen extends StatelessWidget {
  const AccountInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(text: S().myAccount, iswidget: false),
      ),
      body: AccountInfoScreenBody(),
    );
  }
}
