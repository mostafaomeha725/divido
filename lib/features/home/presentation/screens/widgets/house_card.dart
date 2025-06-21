import 'package:divido/features/home/presentation/screens/widgets/square_house.dart';
import 'package:divido/features/home/presentation/screens/widgets/text_house_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HouseCard extends StatelessWidget {
  const HouseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFF4EA), Color(0xFFFEEEDC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Flexible(flex: 58, child: TextHouseCard()),
          SizedBox(width: 26.w),
          Flexible(flex: 42, child: SquareHouse()),
        ],
      ),
    );
  }
}
