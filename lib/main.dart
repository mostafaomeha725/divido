import 'package:app_links/app_links.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import 'core/di/services_locator.dart';
import 'my_app.dart';

late List<CameraDescription> cameras;
final appLinks = AppLinks();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  cameras = await availableCameras();

  await ServicesLocator().init();

  runApp(MyApp());
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double borderRadius;
  final EdgeInsets padding;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.borderRadius = 16,
    this.padding = const EdgeInsets.symmetric(vertical: 14),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const [
          BoxShadow(
            color: Color(0x57FF5800),
            offset: Offset(0, 42),
            blurRadius: 107,
          ),
          BoxShadow(
            color: Color(0x2EFF5800),
            offset: Offset(0, 24),
            blurRadius: 32,
          ),
          BoxShadow(
            color: Color(0x38FF5800),
            offset: Offset(0, 10),
            blurRadius: 12,
          ),
          BoxShadow(
            color: Color(0x26FF5800),
            offset: Offset(0, 4),
            blurRadius: 4,
          ),
          BoxShadow(
            color: Color(0xFFF1E7E0),
            offset: Offset(0, 0),
            blurRadius: 0,
          ),
          BoxShadow(color: Colors.white, offset: Offset(0, 0), blurRadius: 0),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Stack(
          children: [
            // Gradient Background
            Container(
              padding: padding,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF5700), Color(0xFFEF5200)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),

            // Inner Shadow
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0xFFFFEDDB),
                      offset: Offset(0, 1),
                      blurRadius: 18,
                      spreadRadius: -6,
                    ),
                  ],
                ),
              ),
            ),

            // Radial Highlight
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      Colors.white.withOpacity(0.8),
                      Colors.white.withOpacity(0.0),
                    ],
                    radius: 1.2,
                  ),
                ),
              ),
            ),

            // Click Layer
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onPressed,
                child: Container(
                  alignment: Alignment.center,
                  padding: padding,
                  child: Text(
                    text,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
