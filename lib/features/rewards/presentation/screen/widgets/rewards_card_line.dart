import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RewardsCardLine extends StatelessWidget {
  const RewardsCardLine({super.key, this.widthFactor = 0.5});

  final double widthFactor;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: Stack(
        children: [
          Container(
            height: 10.h,
            color: Colors.white.withValues(alpha: 0.7),
          ),
          FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: widthFactor,
            child: Container(
              height: 10.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                gradient: const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xFFFF7000), Color(0xFFF1BF94)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
