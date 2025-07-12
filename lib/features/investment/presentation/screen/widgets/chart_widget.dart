import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChartWidget extends StatefulWidget {
  final String selectedRange;
  final Map<String, List<FlSpot>> chartDataByRange;

  const ChartWidget({
    super.key,
    required this.selectedRange,
    required this.chartDataByRange,
  });

  @override
  State<ChartWidget> createState() => _ChartWidgetState();
}

class _ChartWidgetState extends State<ChartWidget> {
  @override
  Widget build(BuildContext context) {
    final spots = widget.chartDataByRange[widget.selectedRange] ?? [];
    return SizedBox(
      height: 250.h,
      child: LineChart(
        LineChartData(
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          gridData: FlGridData(show: false),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              color: Colors.orange,
              barWidth: 3,
              belowBarData: BarAreaData(
                show: true,
                color: Colors.orange.withOpacity(0.2),
              ),
              spots: spots,
            ),
          ],
        ),
      ),
    );
  }
}
