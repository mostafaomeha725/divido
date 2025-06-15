

import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/localization/localization_cubit.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppbaronboardingScreen extends StatefulWidget {
  const AppbaronboardingScreen({super.key});

  @override
  State<AppbaronboardingScreen> createState() => _AppbaronboardingScreenState();
}

class _AppbaronboardingScreenState extends State<AppbaronboardingScreen> {
   void _changeLanguage(String languageCode) {
    context.read<LocalizationCubit>().changeLanguage(language: languageCode);
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppSVG(
                assetName: Assets.icon,
                width: 120.w,
              ),
              PopupMenuButton<String>(
                icon: Icon(Icons.language, size: 24.sp),
                onSelected: (String languageCode) {
                  _changeLanguage(languageCode);
                },
                itemBuilder: (BuildContext context) => [
                
                  PopupMenuItem(
                    value: 'en',
                    child: Text('🇺🇸 English', style: font16w400),
                  ),
                    PopupMenuItem(
                    value: 'ar',
                    child: Text('🇸🇦 العربية', style: font16w400),
                  ),
                ],
              ),
              
            ],
          ),
        );
  }
}