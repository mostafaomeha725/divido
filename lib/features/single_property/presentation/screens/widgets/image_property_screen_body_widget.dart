import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/appbar_icon_property.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/image_property_galary.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/ios_share_sheet.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/property_galary.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/wishlist_message.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ImagePropertyScreenBodyWidget extends StatefulWidget {
  const ImagePropertyScreenBodyWidget({super.key});

  @override
  State<ImagePropertyScreenBodyWidget> createState() =>
      _ImagePropertyScreenBodyWidgetState();
}

class _ImagePropertyScreenBodyWidgetState
    extends State<ImagePropertyScreenBodyWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  final double imageHeight = 460;
  String selectedImage = ImagePropertyGalary.singleProperty[0];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onImageTapped(String imagePath) {
    setState(() {
      selectedImage = imagePath;
    });

    context.push(Routes.fullImageViewerScreen, extra: imagePath);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: imageHeight,
      child: Stack(
        children: [
          // Background Image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: AppAsset(
                height: imageHeight,
                assetName: selectedImage,
                key: ValueKey(selectedImage),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Gallery with Slide Animation
          Positioned(
            top: imageHeight - 120,
            left: 0,
            right: 0,
            child: SlideTransition(
              position: _offsetAnimation,
              child: PropertyGallery(
                selectedImage: selectedImage,
                onImageTap: _onImageTapped,
                isCompact: true,
              ),
            ),
          ),

          // Top bar
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppbarIconProperty(
                  icon: Icons.arrow_back_ios_new,
                  color: Colors.white,
                  onTap: () => GoRouter.of(context).pop(),
                ),
                Row(
                  children: [
                    AppbarIconProperty(
                      icon: Icons.bookmark_border_sharp,
                      onTap: () => showWishlistMessage(context),
                    ),
                    const SizedBox(width: 12),
                    AppbarIconProperty(
                      icon: Icons.share,
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: const Color(0xffe9e9e9),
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
        ],
      ),
    );
  }
}
