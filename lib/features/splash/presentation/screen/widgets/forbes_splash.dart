import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class ForbesSplash extends StatelessWidget {
  const ForbesSplash({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
              children: const [
               AppText('Trusted By',style: TextStyle(
                fontSize: 18,fontWeight: FontWeight.w300,fontFamily: "Tajawal",
               ),alignment:AlignmentDirectional.center,),
                SizedBox(height: 16),
             AppSVG(assetName: Assets.forbes),
              ],
            );
  }
}