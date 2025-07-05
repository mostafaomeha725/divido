import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class PaymentOptionSelectionMethod extends StatelessWidget {
  final String assetName;
  final String title;
  final String subtitle;
  final bool isSelected;
  final bool isDefault;
  final VoidCallback? onTap;

  const PaymentOptionSelectionMethod({
    super.key,
    required this.assetName,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    this.isDefault = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Icon Box
        Container(
          width: 32,
          height: 32,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(7),
          ),
          child: AppSVG(
            assetName: assetName,
            color: Colors.grey,
            width: 20,
            height: 18,
          ),
        ),
        const SizedBox(width: 12),

        // Title
        AppText(title, style: font14w400),
        const SizedBox(width: 12),

        // Subtitle or badge
        isDefault
            ? Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: AppText(subtitle, style: font12w400),
              )
            : AppText(subtitle, style: font14w400),

        const Spacer(),

        // ✅ Equal-size Selection Circle
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? const Color(0xFFFF6B00) : Colors.grey,
                width: 2,
              ),
              color: isSelected ? const Color(0xFFFF6B00) : Colors.transparent,
            ),
            child: isSelected
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : null,
          ),
        ),
      ],
    );
  }
}
