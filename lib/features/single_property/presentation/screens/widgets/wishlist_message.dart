import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

void showWishlistMessage(BuildContext context) {
  final overlay = Overlay.of(context);
  late OverlayEntry entry;

  entry = OverlayEntry(builder: (_) => WishlistMessage());

  overlay.insert(entry);

  // إخفاء بعد 2.5 ثانية
  Future.delayed(const Duration(seconds: 2), () {
    entry.remove();
  });
}

class WishlistMessage extends StatelessWidget {
  const WishlistMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.only(top: 12, right: 16, left: 16),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ✅ الدائرة الخارجية + الداخلية + الأيقونة
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xffe9f9f0), // الأخضر الفاتح الخارجي
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: Color(0xff00C566), // الأخضر الداكن الداخلي
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(Icons.check, color: Colors.white, size: 14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // ✅ النصوص
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppText(
                        "Added to Wishlist",
                        style: font18w500.copyWith(color: Color(0xff1FC16B)),
                      ),
                      SizedBox(height: 4),
                      AppText(
                        "This property has been saved. You can view it anytime in your wishlist",
                        style: font16w400,
                        overflow: TextOverflow.visible,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
