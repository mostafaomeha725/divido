import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/single_property/presentation/screens/investment_amount_sheet_screen.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/all_widget_property_screen_body.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/image_property_screen_body_widget.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/similar_properties_section.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PropertyScreenBody extends StatelessWidget {
  const PropertyScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 100.h),
          child: Column(
            children: const [
              ImagePropertyScreenBodyWidget(),
              AllWidgetPropertyScreenBody(),
              SimilarPropertiesSection(),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            color: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                Expanded(
                  flex: 10,
                  child: ButtonLeftIcon.icon(
                    color: Colors.grey.shade200,
                    text: S().virtualTour,
                    textColor: Colors.black,
                    onPressed: () {
                      GoRouter.of(context).push(Routes.virtualTourScreen);
                    },
                    child: AppSVG(assetName: Assets.threeD),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  flex: 10,
                  child: AppButton(
                    text: S().startInvesting,
                    color: const Color(0xffFF7000),
                    onPressed: () {
                      InvestmentAmountSheetScreen.investmentAmountSheetScreen(
                        context: context,
                      );
                    },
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
