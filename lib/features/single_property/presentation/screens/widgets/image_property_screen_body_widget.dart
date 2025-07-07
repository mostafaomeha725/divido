import 'dart:io';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/appbar_icon_property.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/image_property_galary.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/property_galary.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/wishlist_message.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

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

  final double imageHeight = 460.h;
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

  Future<void> _shareSelectedImage() async {
    try {
      final byteData = await rootBundle.load(selectedImage);
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/shared_image.jpg');
      await file.writeAsBytes(byteData.buffer.asUint8List());

      // ignore: deprecated_member_use
      await Share.shareXFiles([XFile(file.path)], subject: S().dividoProperty);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: AppText(S().errorSharingImage)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: imageHeight,
      child: Stack(
        children: [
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
          Positioned(
            top: imageHeight - 120.h,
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
          Positioned(
            top: 50.h,
            left: 16.w,
            right: 16.w,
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
                    SizedBox(width: 12.w),
                    AppbarIconProperty(
                      icon: Icons.share,
                      onTap: _shareSelectedImage,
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
