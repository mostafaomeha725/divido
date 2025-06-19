import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class TitleTextfield extends StatelessWidget {
  const TitleTextfield({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppText(text, style: font18w500),
        AppText("  *", style: font20w500.copyWith(color: Colors.red)),
      ],
    );
  }
}
