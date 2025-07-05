import 'package:divido/core/theme/styles.dart';
import 'package:divido/features/home/presentation/screens/widgets/custom_icon_home.dart';
import 'package:flutter/material.dart';

class TagIconPropertyCard extends StatelessWidget {
  final String text;
  final String text2;

  final String assetName;
  final bool isIcon;

  const TagIconPropertyCard({
    super.key,
    required this.text,
    required this.assetName,
    this.isIcon = true,
    required this.text2,
  });

  @override
  Widget build(BuildContext context) {
    return CustomHomeIcon(
      assetName: assetName,
      text: text,
      style: font10w700.copyWith(color: Colors.black),
      backgroundColor: Color(0xffF0F0F0),
      borderColor: Colors.black,
      isIcon: isIcon,
      text2: text2,
    );
  }
}
