import 'package:divido/features/investment/presentation/screen/widgets/checkout_portfolio_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class CheckoutPortfolioScreen extends StatelessWidget {
  const CheckoutPortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(text: S().goBack, iswidget: false),
      ),
      body: CheckoutPortfolioScreenBody(),
    );
  }
}
