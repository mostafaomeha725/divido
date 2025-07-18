import 'package:divido/features/home/presentation/screens/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookMarksScreenBody extends StatelessWidget {
  const BookMarksScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Column(
          children: [
            SizedBox(height: 34.h),
            const PropertyCard(issaved: true),
            SizedBox(height: 62.h),
            const PropertyCard(issaved: true),
            SizedBox(height: 62.h),
            const PropertyCard(issaved: true),
            SizedBox(height: 62.h),
          ],
        ),
      ),
    );
  }
}
