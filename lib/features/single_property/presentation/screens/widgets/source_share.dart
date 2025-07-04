import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class SourceShare extends StatelessWidget {
  const SourceShare({super.key, required this.assetName, required this.text});

  final String assetName;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90, // تثبيت العرض كمان
      child: Column(
        children: [
          // حاوية بثبات ارتفاع الصورة
          SizedBox(
            height: 63, // نفس القيمة لكل الصور
            width: 63,
            child: Center(
              child: AppAsset(assetName: assetName, width: 60, height: 60),
              // صغّر الصورة نفسها حسب الحاجة
            ),
          ),
          const SizedBox(height: 4),
          AppText(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            alignment: AlignmentDirectional.center,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
