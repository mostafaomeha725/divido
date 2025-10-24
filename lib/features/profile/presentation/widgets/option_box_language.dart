import 'package:divido/core/localization/localization_cubit.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptionBoxLanguage extends StatefulWidget {
  const OptionBoxLanguage({super.key});

  @override
  State<OptionBoxLanguage> createState() => _OptionBoxLanguageState();
}

class _OptionBoxLanguageState extends State<OptionBoxLanguage> {
  late String selectedLang;

  final Map<String, String> languages = {'ar': 'العربية', 'en': 'English'};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final currentLang = Localizations.localeOf(context).languageCode;
    selectedLang = currentLang;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: languages.entries.map((entry) {
          final langCode = entry.key;
          final label = entry.value;
          final isSelected = langCode == selectedLang;

          Color backgroundColor = Colors.white;
          Color borderColor = Colors.black54;
          Widget? innerCircle;

          if (isSelected) {
            innerCircle = Center(
              child: Container(
                width: 10.w,
                height: 10.h,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffFF7000),
                ),
              ),
            );
            borderColor = const Color(0xffFF7000);
            backgroundColor = const Color(0xFFFFF4EB);
          }

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedLang = langCode;
              });
              context.read<LocalizationCubit>().changeLanguage(
                language: langCode,
              );
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 16.h),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: backgroundColor,
                border: Border.all(color: borderColor, width: 1.5.w),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    label,
                    style: font18w500.copyWith(
                      fontSize: 18.sp,
                      color: Colors.black,
                    ),
                  ),
                  Container(
                    width: 22.w,
                    height: 22.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: borderColor, width: 2.w),
                    ),
                    child: innerCircle,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
