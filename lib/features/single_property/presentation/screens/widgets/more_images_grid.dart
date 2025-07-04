import 'package:divido/core/widgets/app_asset.dart';
import 'package:flutter/material.dart';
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
      height: 400,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                onImageTap(images[index]);
                GoRouter.of(context).pop();
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AppAsset(assetName: images[index], fit: BoxFit.cover),
              ),
            );
          },
        ),
      ),
    );
  }
}
