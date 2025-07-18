import 'package:divido/features/profile/presentation/screen/widgets/learn_with_divido_tab_section.dart';
import 'package:flutter/material.dart';

class LearnWithDividoScreenBody extends StatelessWidget {
  const LearnWithDividoScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(children: [LearnWithDividoTabSection()]),
    );
  }
}
