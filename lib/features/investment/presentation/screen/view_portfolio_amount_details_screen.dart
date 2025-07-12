import 'package:divido/features/investment/presentation/screen/widgets/view_portfolio_amount_details_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class ViewPortfolioAmountDetailsScreen extends StatelessWidget {
  const ViewPortfolioAmountDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(text: S().viewYourInvestments, iswidget: false),
      ),
      body: ViewPortfolioAmountDetailsScreenBody(),
    );
  }
}
