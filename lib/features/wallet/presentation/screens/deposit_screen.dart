import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/deposit_screen_body.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class DepositScreen extends StatelessWidget {
  const DepositScreen({super.key, required this.price});
  final String price;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(text: S().deposit, iswidget: false),
      ),
      body: DepositScreenBody(price: price),
    );
  }
}
