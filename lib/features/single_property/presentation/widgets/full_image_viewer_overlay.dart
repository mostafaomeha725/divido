import 'dart:io';

import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/widgets/appbar_icon_property.dart';
import 'package:divido/features/single_property/presentation/widgets/property_galary.dart';
import 'package:divido/features/single_property/presentation/widgets/wishlist_message.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class FullImageViewerOverlay extends StatefulWidget {
  final List<String> images;
  final String initialImage;

  const FullImageViewerOverlay({
    super.key,
    required this.images,
    required this.initialImage,
  });

  @override
  State<FullImageViewerOverlay> createState() =>
      _FullImageViewerOverlayState();
}

class _FullImageViewerOverlayState
    extends State<FullImageViewerOverlay>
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

    _offsetAnimation =
        Tween<Offset>(
          begin: Offset(0, 0.2),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        );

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

  Future<void> _shareSelectedImage() async {
    try {
      final byteData = await rootBundle.load(selectedImage);
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/shared_image.jpg');
      await file.writeAsBytes(byteData.buffer.asUint8List());

      // ignore: deprecated_member_use
      await Share.shareXFiles([
        XFile(file.path),
      ], subject: S().dividoProperty);
    } catch (e) {
      debugPrint('${S().errorSharingImage} $e');
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(
        SnackBar(content: AppText(S().errorSharingImage)),
      );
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
              child: AppImage(
                key: ValueKey(selectedImage),
                imageUrl: selectedImage,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 16.w,
            top: MediaQuery.of(context).size.height / 2 - 24.h,
            child: GestureDetector(
              onTap: _goToPreviousImage,
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                radius: 24.r,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 18.sp,
                ),
              ),
            ),
          ),
          Positioned(
            top: 50.h,
            left: 16.w,
            right: 16.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppbarIconProperty(
                  isgalary: true,
                  icon: Icons.arrow_back_ios_new,
                  color: Colors.black,
                  onTap: () => GoRouter.of(context).pop(),
                ),
                Row(
                  children: [
                    AppbarIconProperty(
                      icon: Icons.bookmark_border_sharp,
                      isgalary: true,
                      color: Colors.black,
                      onTap: () => showWishlistMessage(context),
                    ),
                    SizedBox(width: 12.w),
                    AppbarIconProperty(
                      icon: Icons.share,
                      color: Colors.black,
                      isgalary: true,
                      onTap: _shareSelectedImage,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            right: 16.w,
            top: MediaQuery.of(context).size.height / 2 - 24.h,
            child: GestureDetector(
              onTap: _goToNextImage,
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                radius: 24.r,
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 18.sp,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 60.h,
            left: 0,
            right: 0,
            child: SlideTransition(
              position: _offsetAnimation,
              child: PropertyGallery(
                allImages: widget.images,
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
