import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/features/home/presentation/screens/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SimilarPropertiesSection extends StatefulWidget {
  const SimilarPropertiesSection({super.key});

  @override
  State<SimilarPropertiesSection> createState() =>
      _SimilarPropertiesSectionState();
}

class _SimilarPropertiesSectionState extends State<SimilarPropertiesSection> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  final int propertyCount = 5;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          SizedBox(
            height: 520, // نفس ارتفاع الكارت بالظبط
            child: PageView.builder(
              controller: _pageController,
              itemCount: propertyCount,
              itemBuilder: (context, index) {
                return Padding(
                  // ✅ padding على اليمين فقط لو حبيت
                  padding: const EdgeInsets.only(right: 16.0),
                  child: const PropertyCard(),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          SmoothPageIndicator(
            controller: _pageController,
            count: propertyCount,
            effect: ExpandingDotsEffect(
              dotColor: Colors.grey.shade300,
              activeDotColor: Colors.orange,
              dotHeight: 8,
              dotWidth: 8,
              expansionFactor: 3,
            ),
          ),
        ],
      ),
    );
  }
}

class VirtualTourScreen extends StatelessWidget {
  const VirtualTourScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // الصورة التفاعلية
          InteractiveViewer(
            panEnabled: true,
            minScale: 1,
            maxScale: 3,
            child: AppAsset(
              assetName: Assets.propertyimage,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),

          // hotspot
          const Positioned(
            top: 120,
            left: 30,
            child: _Hotspot(label: "Living room"),
          ),

          // تعليمات السحب
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _GestureInstruction(
                    icon: Icons.swipe_vertical,
                    text: 'Swipe up or down\nwith one finger',
                  ),
                  _GestureInstruction(
                    icon: Icons.swipe,
                    text: 'Swipe left or right\nwith one finger',
                  ),
                  _GestureInstruction(
                    icon: Icons.zoom_out_map,
                    text: 'Pinch in or out with\ntwo fingers',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// مكون hotspot
class _Hotspot extends StatelessWidget {
  final String label;

  const _Hotspot({required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(label, style: const TextStyle(color: Colors.white)),
        ),
        const SizedBox(height: 4),
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade400),
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}

// مكون تعليمات الإيماءات
class _GestureInstruction extends StatelessWidget {
  final IconData icon;
  final String text;

  const _GestureInstruction({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 32),
        const SizedBox(height: 8),
        Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
