import 'package:divido/features/profile/presentation/screen/widgets/learn_section_content.dart';
import 'package:flutter/material.dart';

class LearnWithDividoTabContent extends StatelessWidget {
  final int selectedIndex;

  const LearnWithDividoTabContent({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    switch (selectedIndex) {
      case 0:
        return const LearnSectionContent();
      case 1:
        return const LearnSectionContent();
      case 2:
        return const LearnSectionContent();
      default:
        return const SizedBox.shrink();
    }
  }
}
