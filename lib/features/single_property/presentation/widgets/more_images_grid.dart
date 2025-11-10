import 'package:divido/core/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class MoreImagesGrid extends StatelessWidget {
  final List<String> images;
  final void Function(String imagePath) onImageTap;

  const MoreImagesGrid({
    super.key,
    required this.images,
    required this.onImageTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400.h,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                onImageTap(images[index]);
                GoRouter.of(context).pop();
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: AppImage(
                  imageUrl: images[index],
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
