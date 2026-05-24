import 'package:flutter/material.dart';

import 'package:fl_chart/fl_chart.dart';

import '../models/graph_point.dart';

class FateGraphWidget
    extends StatelessWidget {

  final List<GraphPoint> fatePoints;

  final List<GraphPoint> willPoints;

  const FateGraphWidget({

    super.key,

    required this.fatePoints,

    required this.willPoints,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      height: 320,

      child: LineChart(

        LineChartData(

          minY: 0,
          maxY: 9,

          minX: 0,
          maxX: 72,

          gridData: FlGridData(
            show: true,
          ),

          titlesData: FlTitlesData(

            bottomTitles: AxisTitles(

              sideTitles: SideTitles(

                showTitles: true,

                interval: 12,

                getTitlesWidget:
                    (value, meta) {

                  return Text(
                    value.toInt().toString(),
                  );
                },
              ),
            ),

            leftTitles: AxisTitles(

              sideTitles: SideTitles(

                showTitles: true,

                interval: 1,
              ),
            ),
          ),

          borderData: FlBorderData(
            show: true,
          ),

          lineBarsData: [

            /// судьба
            LineChartBarData(

              spots: fatePoints.map(

                (p) {

                  return FlSpot(
                    p.age.toDouble(),
                    p.value.toDouble(),
                  );
                },
              ).toList(),

              isCurved: false,

              dotData: FlDotData(
                show: true,
              ),

              color: Colors.black,

              barWidth: 3,
            ),

            /// воля
            LineChartBarData(

              spots: willPoints.map(

                (p) {

                  return FlSpot(
                    p.age.toDouble(),
                    p.value.toDouble(),
                  );
                },
              ).toList(),

              isCurved: false,

              dotData: FlDotData(
                show: true,
              ),

              color: Colors.red,

              barWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
}