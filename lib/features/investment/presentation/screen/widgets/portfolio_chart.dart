import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PortfolioChart extends StatelessWidget {
  const PortfolioChart({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.6,
      child: LineChart(
        LineChartData(
          backgroundColor: Colors.transparent,
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final yearLabels = ['Y1', 'Y2', 'Y3', 'Y4', 'Y5'];
                  if (value.toInt() >= 0 && value.toInt() < yearLabels.length) {
                    return Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: Text(
                        yearLabels[value.toInt()],
                        style: TextStyle(fontSize: 10.sp),
                      ),
                    );
                  }
                  return const SizedBox();
                },
                reservedSize: 30.w,
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 100,
                getTitlesWidget: (value, meta) {
                  if (value % 100 == 0 && value >= 100 && value <= 400) {
                    return Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: Text(
                        '${value.toInt()}k',
                        style: TextStyle(fontSize: 10.sp),
                      ),
                    );
                  }
                  return const SizedBox();
                },
                reservedSize: 40.w,
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 4,
          minY: 100,
          maxY: 420,
          lineBarsData: [
            LineChartBarData(
              spots: [
                FlSpot(0, 100),
                FlSpot(1, 160),
                FlSpot(2, 220),
                FlSpot(3, 300),
                FlSpot(4, 397),
              ],
              isCurved: true,
              color: const Color(0xFFFF7A00),
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: const Color(0x33FF7A00),
              ),
              barWidth: 3.w,
            ),
          ],
        ),
      ),
    );
  }
}
