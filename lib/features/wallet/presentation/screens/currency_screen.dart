import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/currency_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: GestureDetector(
          onTap: () {
            GoRouter.of(context).pop();
          },
          child: AppSVG(assetName: Assets.back),
        ),
      ),
      body: CurrencyScreenBody(),
    );
  }
}
