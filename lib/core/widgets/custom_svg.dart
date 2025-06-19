import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '/core/cache/preferences_storage.dart';
import '/core/di/services_locator.dart';

class CustomSvgImages extends StatelessWidget {
  const CustomSvgImages({
    super.key,
    this.height = 24,
    this.width = 24,
    this.imageNamed,
    this.imageLink,
    this.color,
    this.fit = BoxFit.contain,
    this.isReverse = false,
    this.isRotate = false,
  });

  final double? height;
  final double? width;
  final String? imageNamed;
  final String? imageLink;
  final BoxFit fit;
  final Color? color;
  final bool isReverse;
  final bool isRotate;

  @override
  Widget build(BuildContext context) {
    String assetPath = '';
    if (imageNamed != null) {
      assetPath = imageNamed!;
      if (!assetPath.contains('assets')) {
        assetPath = "assets/svg/$assetPath.svg";
      }
    }

    return imageNamed != null
        ? Transform(
            alignment: Alignment.center,
            transform: isRotate
                ? Matrix4.rotationY(180 * 3.1415927 / 180)
                : isReverse
                ? sl<PreferencesStorage>().isArabic()
                      ? Matrix4.rotationY(180 * 3.1415927 / 180)
                      : Matrix4.identity()
                : sl<PreferencesStorage>().isEnglish()
                ? Matrix4.rotationY(180 * 3.1415927 / 180)
                : Matrix4.identity(),
            child: SvgPicture.asset(
              assetPath,
              fit: fit,
              colorFilter: color != null
                  ? ColorFilter.mode(color!, BlendMode.srcIn)
                  : null,
              height: height,
              width: width,
            ),
          )
        : imageLink != null
        ? SvgPicture.network(
            imageLink!,
            fit: fit,
            colorFilter: color != null
                ? ColorFilter.mode(color!, BlendMode.srcIn)
                : null,
            height: height,
            width: width,
          )
        : const SizedBox();
  }
}
