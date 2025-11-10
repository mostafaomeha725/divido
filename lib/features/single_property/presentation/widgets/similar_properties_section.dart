import 'package:divido/features/home/presentation/screens/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SimilarPropertiesSection extends StatefulWidget {
  const SimilarPropertiesSection({super.key});

  @override
  State<SimilarPropertiesSection> createState() =>
      _SimilarPropertiesSectionState();
}

class _SimilarPropertiesSectionState extends State<SimilarPropertiesSection> {
  final PageController _pageController = PageController(viewportFraction: 0.90);
  final int propertyCount = 5;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          SizedBox(
            height: 540.h,
            child: PageView.builder(
              controller: _pageController,
              itemCount: propertyCount,
              itemBuilder: (context, index) {
                return FractionallySizedBox(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: EdgeInsets.only(right: 12.w),
                      child: const PropertyCard(),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 16.h),
          SmoothPageIndicator(
            controller: _pageController,
            count: propertyCount,
            effect: ExpandingDotsEffect(
              dotColor: Colors.grey.shade300,
              activeDotColor: Colors.orange,
              dotHeight: 8.h,
              dotWidth: 8.w,
              expansionFactor: 3,
            ),
          ),
        ],
      ),
    );
  }
}
