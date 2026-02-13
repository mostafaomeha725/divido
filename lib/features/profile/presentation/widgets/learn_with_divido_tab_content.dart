import 'package:divido/features/profile/presentation/widgets/insights_section_content.dart';
import 'package:divido/features/profile/presentation/widgets/learn_section_content.dart';
import 'package:divido/features/profile/presentation/widgets/story_section_content.dart';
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
        return const StorySectionContent();
      case 2:
        return const InsightsSectionContent();
      default:
        return const SizedBox.shrink();
    }
  }
}
