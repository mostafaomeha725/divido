import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/features/splash/presentation/screen/widgets/on_boarding_view_body.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.language),
                AppSVG(assetName: Assets.icon,width:120 ,),
                

          ],
        ),
      ),
      body: OnBoardingViewBody(
        
      ),
    );
  }
}