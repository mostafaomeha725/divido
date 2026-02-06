import 'package:divido/features/home/presentation/screens/widgets/available_section_content.dart';
import 'package:divido/features/home/presentation/screens/widgets/exited_section_content.dart';
import 'package:divido/features/home/presentation/screens/widgets/funded_section_content.dart';
import 'package:flutter/material.dart';

class HomeTabContent extends StatelessWidget {
  final int selectedIndex;

  const HomeTabContent({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    switch (selectedIndex) {
      case 0:
        return const AvailableSectionContent(selectedIndex: 0);
      case 1:
        return const FundedSectionContent();
      case 2:
        return const ExitedSectionContent();
      default:
        return const SizedBox.shrink();
    }
  }
}
