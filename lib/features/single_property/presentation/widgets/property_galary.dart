import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/widgets/more_images_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PropertyGallery extends StatelessWidget {
  final String selectedImage;
  final Function(String) onImageTap;
  final bool isCompact;
  final List<String> allImages;

  const PropertyGallery({
    super.key,
    required this.selectedImage,
    required this.onImageTap,
    required this.allImages,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    // final allImages = ImagePropertyGalary.singleProperty;

    if (isCompact) {
      final maxVisible = 3;
      final showExtra = allImages.length > maxVisible;
      final visibleImages = showExtra
          ? allImages.sublist(0, maxVisible)
          : allImages;
      final remainingCount = allImages.length - maxVisible;

      return SizedBox(
        height: 70.h,
        width: 65.w,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 76.w),
          itemCount: visibleImages.length + (showExtra ? 1 : 0),
          separatorBuilder: (context, index) => SizedBox(width: 8.w),
          itemBuilder: (context, index) {
            if (index < visibleImages.length) {
              final isSelected =
                  selectedImage == visibleImages[index];
              return GestureDetector(
                onTap: () => onImageTap(visibleImages[index]),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffc4c3c2),
                    border: isSelected
                        ? Border.all(
                            color: const Color(0xffFF7000),
                            width: 2.w,
                          )
                        : null,
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(2.5.w),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: AppImage(
                        imageUrl: visibleImages[index],
                        width: 63.w,
                        height: 63.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              );
            } else {
              return GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24.r),
                      ),
                    ),
                    builder: (_) => MoreImagesGrid(
                      images: allImages.sublist(maxVisible),
                      onImageTap: onImageTap,
                    ),
                  );
                },
                child: Container(
                  width: 63.w,
                  height: 63.h,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.center,
                  child: AppText(
                    '+$remainingCount',
                    alignment: AlignmentDirectional.center,
                    style: font14w500.copyWith(color: Colors.white),
                  ),
                ),
              );
            }
          },
        ),
      );
    }

    return SizedBox(
      height: 80.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemCount: allImages.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final image = allImages[index];
          final isSelected = image == selectedImage;
          return GestureDetector(
            onTap: () => onImageTap(image),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: isSelected
                      ? Colors.orange
                      : Colors.transparent,
                  width: 2.w,
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: AppImage(
                imageUrl: image,
                width: 60.w,
                height: 60.h,
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
