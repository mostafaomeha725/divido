import 'package:divido/core/extensions/ext.dart';
import 'package:divido/core/widgets/default_app_bar.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class HowDividoWorksScreen extends StatefulWidget {
  const HowDividoWorksScreen({super.key});

  @override
  State<HowDividoWorksScreen> createState() =>
      _HowDividoWorksScreenState();
}

class _HowDividoWorksScreenState extends State<HowDividoWorksScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: S().howDividoWorks,
        enableBack: true,
      ),
      body: Column(
        children: [
          GestureDetector(
            onTap: () {
              launchUrl(
                Uri.parse(
                  'https://www.youtube.com/watch?v=7fzZaUct_Us',
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 16.h,
              ),
              width: double.infinity,
              height: 240.h,
              decoration: BoxDecoration(
                color: const Color(0xFFD9D9D9),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Icon(
                Icons.play_circle_outline_rounded,
                size: 125.sp,
                color: '#FF7000'.toColor(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
