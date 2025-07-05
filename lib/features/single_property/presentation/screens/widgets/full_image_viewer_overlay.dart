import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/appbar_icon_property.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/ios_share_sheet.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/property_galary.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/wishlist_message.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FullImageViewerOverlay extends StatefulWidget {
  final List<String> images;
  final String initialImage;

  const FullImageViewerOverlay({
    super.key,
    required this.images,
    required this.initialImage,
  });

  @override
  State<FullImageViewerOverlay> createState() => _FullImageViewerOverlayState();
}

class _FullImageViewerOverlayState extends State<FullImageViewerOverlay>
    with SingleTickerProviderStateMixin {
  late String selectedImage;
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    selectedImage = widget.initialImage;

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  void _onImageTapped(String imagePath) {
    setState(() {
      selectedImage = imagePath;
    });
  }

  void _goToPreviousImage() {
    final currentIndex = widget.images.indexOf(selectedImage);
    if (currentIndex > 0) {
      setState(() {
        selectedImage = widget.images[currentIndex - 1];
      });
    }
  }

  void _goToNextImage() {
    final currentIndex = widget.images.indexOf(selectedImage);
    if (currentIndex < widget.images.length - 1) {
      setState(() {
        selectedImage = widget.images[currentIndex + 1];
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: AppAsset(
                key: ValueKey(selectedImage),
                assetName: selectedImage,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            left: 16,
            top: MediaQuery.of(context).size.height / 2 - 24,
            child: GestureDetector(
              onTap: _goToPreviousImage,
              child: const CircleAvatar(
                backgroundColor: Colors.black45,
                child: Icon(Icons.arrow_back_ios_new, color: Colors.white),
              ),
            ),
          ),

          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppbarIconProperty(
                  isgalary: true,
                  icon: Icons.arrow_back_ios_new,
                  color: Colors.black,
                  onTap: () {
                    GoRouter.of(context).pop();
                  },
                ),
                Row(
                  children: [
                    AppbarIconProperty(
                      icon: Icons.bookmark_border_sharp,
                      isgalary: true,
                      color: Colors.black,
                      onTap: () {
                        showWishlistMessage(context);
                      },
                    ),
                    SizedBox(width: 12),
                    AppbarIconProperty(
                      icon: Icons.share,
                      color: Colors.black,
                      isgalary: true,
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Color(0xffe9e9e9),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          isScrollControlled: true,
                          builder: (context) => const IOSShareSheet(),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Right Arrow
          Positioned(
            right: 16,
            top: MediaQuery.of(context).size.height / 2 - 24,
            child: GestureDetector(
              onTap: _goToNextImage,
              child: const CircleAvatar(
                backgroundColor: Colors.black45,
                child: Icon(Icons.arrow_forward_ios, color: Colors.white),
              ),
            ),
          ),

          // Gallery thumbnails
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: SlideTransition(
              position: _offsetAnimation,
              child: PropertyGallery(
                selectedImage: selectedImage,
                onImageTap: _onImageTapped,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
