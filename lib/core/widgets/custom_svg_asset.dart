import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomSVG extends StatelessWidget {
  final String svgPath;
  final double? height;
  final double? width;
  final BoxFit fit;
  final bool isAsset;
  final Color? color;

  const CustomSVG.asset(
      {super.key,
      required this.svgPath,
      this.height,
      this.width,
      this.fit = BoxFit.contain,
      this.color})
      : isAsset = true;

  const CustomSVG.file(
      {super.key,
      required this.svgPath,
      this.height,
      this.width,
      this.fit = BoxFit.contain,
      this.color})
      : isAsset = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: isAsset
          ? SvgPicture.asset(
              'assets/svg/$svgPath.svg',
              fit: fit,
              color: color,
            )
          : SvgPicture.file(
              File(svgPath),
              fit: fit,
              color: color,
            ),
    );
  }
}
