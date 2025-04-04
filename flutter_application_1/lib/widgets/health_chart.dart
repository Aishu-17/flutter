import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class HealthChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: [
                FlSpot(0, 120),
                FlSpot(1, 118),
                FlSpot(2, 116),
                FlSpot(3, 119),
                FlSpot(4, 122),
              ],
              isCurved: true,
              gradient: LinearGradient(colors: [Colors.blue]),
              barWidth: 4,
            ),
          ],
        ),
      ),
    );
  }
}
