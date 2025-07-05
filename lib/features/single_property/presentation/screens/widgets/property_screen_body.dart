import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/all_widget_property_screen_body.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/image_property_screen_body_widget.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/similar_properties_section.dart';
import 'package:flutter/material.dart';

class PropertyScreenBody extends StatelessWidget {
  const PropertyScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100), // space for buttons
          child: Column(
            children: const [
              ImagePropertyScreenBodyWidget(),
              AllWidgetPropertyScreenBody(),
              SimilarPropertiesSection(),
            ],
          ),
        ),

        // Fixed bottom buttons
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  flex: 10,
                  child: ButtonLeftIcon.icon(
                    color: Colors.grey.shade200,
                    text: 'Virtual Tour',
                    textColor: Colors.black,
                    onPressed: () {},
                    child: AppSVG(assetName: Assets.threeD),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 10,
                  child: AppButton(
                    text: 'Start Investing',
                    color: Color(0xffFF7000),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
