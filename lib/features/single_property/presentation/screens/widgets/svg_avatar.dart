import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';

class SvgAvatar extends StatelessWidget {
  final String asset;
  const SvgAvatar(this.asset, {super.key});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        width: 24,
        height: 24,
        color: Colors.white,
        child: AppSVG(assetName: asset),
      ),
    );
  }
}
