import 'package:divido/features/profile/presentation/widgets/real_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideoTestimonialsHorizontalRealCard extends StatelessWidget {
  const VideoTestimonialsHorizontalRealCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 284.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: 5,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          return ReelCard(
            imageUrl: "",
            title: "Title Here",
            subtitle: "Short Distribution Short Distribution here",
          );
        },
      ),
    );
  }
}
