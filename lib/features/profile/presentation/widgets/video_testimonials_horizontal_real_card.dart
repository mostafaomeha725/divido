import 'package:divido/features/profile/data/model/divido_voices_response.dart';
import 'package:divido/features/profile/presentation/widgets/real_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideoTestimonialsHorizontalRealCard extends StatelessWidget {
  final List<DividoVoiceVideo>? videos;

  const VideoTestimonialsHorizontalRealCard({super.key, this.videos});

  @override
  Widget build(BuildContext context) {
    final list = videos ?? [];
    final itemCount = list.isEmpty ? 5 : list.length;
    return SizedBox(
      height: 284.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          if (index < list.length) {
            final video = list[index];
            return ReelCard(
              imageUrl: video.video,
              title: video.title,
              subtitle: video.description,
            );
          }
          return ReelCard(
            imageUrl: '',
            title: 'Title Here',
            subtitle: 'Short Distribution Short Distribution here',
          );
        },
      ),
    );
  }
}
