import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PageIndicator extends StatefulWidget {
  final PageController pageController;

  const PageIndicator({super.key, required this.pageController});

  @override
  State<PageIndicator> createState() => _PageIndicatorState();
}

class _PageIndicatorState extends State<PageIndicator> {
  @override
  void dispose() {
    widget.pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0.30.sh,
      left: 0,
      right: 0,
      child: Center(
        child: SmoothPageIndicator(
          textDirection: TextDirection.ltr,
          controller: widget.pageController,
          count: 5,
          effect: const SlideEffect(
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
