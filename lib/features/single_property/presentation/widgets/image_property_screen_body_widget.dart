import 'package:divido/core/deeplink/features/property.dart';
import 'package:divido/core/deeplink/message_builder.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/features/profile/presentation/cubits/favorites/favorites_cubit.dart';
import 'package:divido/features/single_property/data/models/full_image_viewer_args.dart';
import 'package:divido/features/single_property/presentation/cubit/single_property_cubit.dart';
import 'package:divido/features/single_property/presentation/widgets/appbar_icon_property.dart';
import 'package:divido/features/single_property/presentation/widgets/property_galary.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ImagePropertyScreenBodyWidget extends StatefulWidget {
  const ImagePropertyScreenBodyWidget({
    super.key,
    required this.propertyId,
  });

  final String propertyId;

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
  String selectedImage = '';

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _offsetAnimation =
        Tween<Offset>(
          begin: const Offset(0, 0.5),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onImageTapped(String imagePath, List<String> images) {
    setState(() {
      selectedImage = imagePath;
    });

    context.push(
      Routes.fullImageViewerScreen,
      extra: FullImageViewerArgs(
        images: images,
        initialImage: imagePath,
      ),
    );
  }

  Future<void> _shareSelectedImage() async {
    PropertyDeepLink(
      messageBuilder: DeepLinkMessageBuilder({
        'ar': ReelArabicMessageStrategy(),
        'en': ReelEnglishMessageStrategy(),
      }),
    ).share(
      merchantName: S().dividoProperty,
      propertyId: widget.propertyId,
    );

    // try {
    //   final byteData = await rootBundle.load(selectedImage);
    //   final tempDir = await getTemporaryDirectory();
    //   final file = File('${tempDir.path}/shared_image.jpg');
    //   await file.writeAsBytes(byteData.buffer.asUint8List());

    //   // ignore: deprecated_member_use
    //   await Share.shareXFiles([XFile(file.path)], subject: S().dividoProperty);
    // } catch (e) {
    //   if (mounted) {
    //     ScaffoldMessenger.of(
    //       context,
    //     ).showSnackBar(SnackBar(content: AppText(S().errorSharingImage)));
    //   }
    // }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SinglePropertyCubit, SinglePropertyState>(
      buildWhen: (previous, current) =>
          current is SinglePropertySuccess,
      listener: (context, state) {
        if (state is SinglePropertySuccess) {
          selectedImage = state.property.images[0].image;
        }
      },
      builder: (context, state) {
        return state is SinglePropertySuccess
            ? SizedBox(
                height: imageHeight,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        child: AppImage(
                          height: imageHeight,
                          imageUrl: selectedImage,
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
                          allImages: state.property.images
                              .map((e) => e.image)
                              .toList(),
                          selectedImage: selectedImage,
                          onImageTap: (image) {
                            _onImageTapped(
                              image,
                              state.property.images
                                  .map((e) => e.image)
                                  .toList(),
                            );
                          },
                          isCompact: true,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 50.h,
                      left: 16.w,
                      right: 16.w,
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          AppbarIconProperty(
                            icon: Icons.arrow_back_ios_new,
                            color: Colors.white,
                            onTap: () => GoRouter.of(context).pop(),
                          ),
                          Row(
                            children: [
                              AppbarIconProperty(
                                icon: state.property.isSaved
                                    ? Icons.bookmark
                                    : Icons.bookmark_border_sharp,
                                onTap: () {
                                  setState(() {
                                    state.property.isSaved =
                                        !state.property.isSaved;
                                  });

                                  context
                                      .read<FavoritesCubit>()
                                      .updateSavedProperty(
                                        propertyId: int.parse(
                                          state.property.id,
                                        ),
                                      );

                                  // showWishlistMessage(context);
                                },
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
              )
            : const SizedBox.shrink();
      },
    );
  }
}
