import 'package:divido/core/theme/styles.dart';
import 'package:divido/features/home/presentation/screens/widgets/custom_icon_home.dart';
import 'package:flutter/material.dart';

class TagIconPropertyCard extends StatelessWidget {
  final String text;
  final String assetName;
  const TagIconPropertyCard({
    super.key,
    required this.text,
    required this.assetName,
  });

  @override
  Widget build(BuildContext context) {
    return CustomHomeIcon(
      assetName: assetName,
      text: text,
      style: font10w400.copyWith(color: Colors.black),
      backgroundColor: Color(0xffF0F0F0),
      borderColor: Colors.black,
    );
  }
}
