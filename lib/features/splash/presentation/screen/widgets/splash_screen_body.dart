
import 'package:divido/features/splash/presentation/screen/widgets/forbes_splash.dart';
import 'package:divido/features/splash/presentation/screen/widgets/icon_splash.dart';
import 'package:flutter/material.dart';

class SplashScreenBody extends StatelessWidget {
  const SplashScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return  Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  Color(0xFFffd3b2),
                  Colors.white,
                ],
                radius: 1,
                center: Alignment.center,
              ),
            ),  
          ),
         
         IconSplash(),
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: ForbesSplash()
          ),
        ],
      
    );
  }
}
