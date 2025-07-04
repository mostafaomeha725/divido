import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/features/splash/presentation/screen/widgets/forbes_splash.dart';
import 'package:divido/features/splash/presentation/screen/widgets/icon_splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SplashScreenBody extends StatefulWidget {
  const SplashScreenBody({super.key});

  @override
  State<SplashScreenBody> createState() => _SplashScreenBodyState();
}

void excuteNaviagtion(BuildContext context) {
  Future.delayed(const Duration(seconds: 3), () {
    // ignore: use_build_context_synchronously
    GoRouter.of(context).pushReplacement(Routes.agreementScreen);


    GoRouter.of(context).pushReplacement(Routes.onboardingScreen);

    GoRouter.of(context).pushReplacement(Routes.personalInformationScreen);
  });
}

class _SplashScreenBodyState extends State<SplashScreenBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      excuteNaviagtion(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              colors: [Color(0xFFffd3b2), Colors.white],
              radius: 1,
              center: Alignment.center,
            ),
          ),
        ),
        IconSplash(),
        Positioned(bottom: 60.w, left: 0, right: 0, child: ForbesSplash()),
      ],
    );
  }
}
