import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/image_property_galary.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/more_images_grid.dart';
import 'package:flutter/material.dart';

class PropertyGallery extends StatelessWidget {
  final String selectedImage;
  final Function(String) onImageTap;
  final bool isCompact; // 👈 يحدد إذا كانت نسخة مضغوطة أم كاملة

  const PropertyGallery({
    super.key,
    required this.selectedImage,
    required this.onImageTap,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final allImages = ImagePropertyGalary.singleProperty;

    if (isCompact) {
      // 👇 النسخة المضغوطة (3 صور فقط + زر +N)
      final maxVisible = 3;
      final showExtra = allImages.length > maxVisible;
      final visibleImages = showExtra
          ? allImages.sublist(0, maxVisible)
          : allImages;
      final remainingCount = allImages.length - maxVisible;

      return SizedBox(
        height: 70,
        width: 65,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 76),
          itemCount: visibleImages.length + (showExtra ? 1 : 0),
          separatorBuilder: (context, index) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            if (index < visibleImages.length) {
              final isSelected = selectedImage == visibleImages[index];
              return GestureDetector(
                onTap: () => onImageTap(visibleImages[index]),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffc4c3c2),
                    border: isSelected
                        ? Border.all(color: const Color(0xffFF7000), width: 2)
                        : null,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.5),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: AppAsset(
                        assetName: visibleImages[index],
                        width: 63,
                        height: 63,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              );
            } else {
              // +N Button
              return GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.white,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    builder: (_) => MoreImagesGrid(
                      images: allImages.sublist(maxVisible),
                      onImageTap: onImageTap,
                    ),
                  );
                },
                child: Container(
                  width: 63,
                  height: 63,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12),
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

    // 👇 النسخة الكاملة (جميع الصور)
    return SizedBox(
      height: 80,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: allImages.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final image = allImages[index];
          final isSelected = image == selectedImage;
          return GestureDetector(
            onTap: () => onImageTap(image),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: isSelected ? Colors.orange : Colors.transparent,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset(
                image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
