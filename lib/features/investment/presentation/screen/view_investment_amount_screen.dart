import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/features/investment/presentation/screen/widgets/view_investment_amount_screen_body.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class ViewInvestmentAmountScreen extends StatelessWidget {
  const ViewInvestmentAmountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(text: S().viewYourInvestments, iswidget: false),
      ),
      body: ViewInvestmentAmountScreenBody(),
    );
  }
}
