import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PageIndicator extends StatelessWidget {
    final PageController pageController ;

   const PageIndicator({super.key, required this.pageController});

  @override
  Widget build(BuildContext context) {
        double screenHeight = MediaQuery.of(context).size.height;

    return  Positioned(
              bottom: screenHeight * 0.30,
              left: 0,
              right: 0,
              child: Center(
                child: SmoothPageIndicator(
                    textDirection: TextDirection.ltr,
                  controller: pageController,
                  count: 5,
                  effect: SlideEffect(
                    
                    spacing: 16,
                    dotWidth: 11,
                    dotHeight: 11,
                    activeDotColor: Color(0xFF4A4A4A),
                    dotColor: Color(0xFFBEBEBE),
                    paintStyle: PaintingStyle.stroke,
                    strokeWidth: 2,
                  ),
                ),
              ),
            );
  }
}