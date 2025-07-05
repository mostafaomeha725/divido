import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class MessageShare extends StatelessWidget {
  const MessageShare({super.key, required this.assetName, required this.text});
  final String assetName;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(radius: 30, backgroundImage: NetworkImage('imageUrl')),
            Positioned(
              bottom: 0,
              right: 0,
              child: AppAsset(
                assetName: assetName, // Replace with your actual path
                height: 16,
                width: 16,
              ),
            ),
          ],
        ),
        SizedBox(height: 6),
        SizedBox(
          width: 90,
          child: AppText(
            text,
            style: font12w400,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            alignment: AlignmentDirectional.center,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
