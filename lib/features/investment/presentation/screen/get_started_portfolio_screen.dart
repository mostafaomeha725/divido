import 'package:divido/features/investment/presentation/screen/widgets/get_started_portfolio_screen_body.dart';
import 'package:flutter/material.dart';

class GetStartedPortfolioScreen extends StatelessWidget {
  const GetStartedPortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GetStartedPortfolioScreenBody(),
    );
  }
}
