import 'package:divido/features/home/presentation/screens/widgets/property_card.dart';
import 'package:divido/features/single_property/presentation/cubit/single_property_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SimilarPropertiesSection extends StatefulWidget {
  const SimilarPropertiesSection({super.key});

  @override
  State<SimilarPropertiesSection> createState() =>
      _SimilarPropertiesSectionState();
}

class _SimilarPropertiesSectionState
    extends State<SimilarPropertiesSection> {
  final PageController _pageController = PageController(
    viewportFraction: 0.90,
  );
  final int propertyCount = 5;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SinglePropertyCubit, SinglePropertyState>(
      builder: (context, state) {
        return state is SimilarPropertiesSuccess
            ? Container(
                color: Colors.white,
                child: Column(
                  children: [
                    SizedBox(
                      height: 540.h,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: state.properties.length,
                        itemBuilder: (context, index) {
                          return FractionallySizedBox(
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Padding(
                                padding: EdgeInsets.only(right: 12.w),
                                child: const PropertyCard(
                                  // property: state.properties[index],
                                  // issaved:
                                  //     state.properties[index].isSaved,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 16.h),
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: state.properties.length,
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
              )
            : const SizedBox.shrink();
      },
    );
  }
}
