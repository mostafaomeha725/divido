import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/utils/app_date_time.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/notification/data/model/notification_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.isRead,
    required this.notificationData,
  });
  final bool isRead;
  final NotificationData notificationData;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isRead
            ? const Color(0xfff6f6fe)
            : const Color(0xFFfff1e5),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 16.h),
            width: 55.w,
            height: 55.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFFF7A00),
                width: 1.5.w,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(10.w),
              child: AppSVG(assetName: Assets.addNotification),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: AppText(
                        notificationData.title,
                        style: font16w500,
                      ),
                    ),
                    AppText(
                      AppDateTime.utcToLocalDateOnly(
                        notificationData.notificationDate,
                      ),
                      style: font16w500,
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                AppText(
                  notificationData.description,
                  maxLines: 2,
                  style: font16w400.copyWith(
                    color: const Color(0xff8A8A8A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
