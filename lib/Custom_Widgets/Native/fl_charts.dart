import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'app_modules.dart';
import 'legend_item.dart';

generateStaticLineChart(
    {required double leadTarget,
    required double totalLead,
    required double ownTarget,
    required double totalOwn}) {
  return SizedBox(
    height: screenHeight * 0.2,
    width: screenWidth * 0.5,
    child: BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: leadTarget <= totalLead ? totalLead + 3 : leadTarget + 3,
        barGroups: [
          BarChartGroupData(
            x: 1,
            barRods: [
              BarChartRodData(toY: leadTarget, color: Colors.red),
              BarChartRodData(toY: totalLead, color: Colors.green),
            ],
          ),
          BarChartGroupData(
            x: 2,
            barRods: [
              BarChartRodData(toY: ownTarget, color: Colors.red),
              BarChartRodData(toY: totalOwn, color: Colors.green),
            ],
          ),
        ],
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 25,
              getTitlesWidget: (value, meta) {
                return Text(value.toInt().toString());
              },
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const style = TextStyle(fontSize: 10, color: Colors.black, fontWeight: FontWeight.w500);
                switch (value.toInt()) {
                  case 1:
                    return const Text('Lead Data', style: style);
                  case 2:
                    return const Text('Own Data', style: style);

                  default:
                    return const Text('');
                }
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: true),
        barTouchData: BarTouchData(enabled: true),
        gridData: const FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: 1,
          verticalInterval: 1,
        ),
      ),
    ),
  );
}

generateDynamicLineChart({required List graphData}) {
  return AspectRatio(
    aspectRatio: 1.7,
    child: BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: double.parse(graphData[0]["target"]!) <=
                double.parse(graphData[0]["total"]!)
            ? double.parse(graphData[0]["total"]!) + 5
            : double.parse(graphData[0]["target"]!) + 5,
        barGroups: graphData.asMap().entries.map((entry) {
          int index = entry.key;
          var data = entry.value;
          return BarChartGroupData(
            x: index + 1,
            barRods: [
              BarChartRodData(
                  toY: double.parse(data["target"]!),
                  color: Colors.teal,
                  width: 8),
              BarChartRodData(
                  toY: double.parse(data["total"]!),
                  color: Colors.red,
                  width: 8),
            ],
          );
        }).toList(),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 25,
              getTitlesWidget: (value, meta) {
                return Text(value.toInt().toString());
              },
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const style = TextStyle(fontSize: 10);
                switch (value.toInt()) {
                  case 1:
                    return const Text('Lead', style: style);
                  case 2:
                    return const Text('Own', style: style);
                  case 3:
                    return const Text('Sales', style: style);

                  default:
                    return const Text('');
                }
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: true),
        barTouchData: BarTouchData(enabled: true),
        // gridData: FlGridData(show: false),
      ),
    ),
  );
}

class PerformancePieChart extends StatelessWidget {
  final double leadTarget;
  final double totalLead;
  final double salesTarget;
  final double totalSales;
  final double ownTarget;
  final double totalOwn;

  PerformancePieChart(
      {super.key,
      required this.leadTarget,
      required this.totalLead,
      required this.salesTarget,
      required this.totalSales,
      required this.ownTarget,
      required this.totalOwn});

  final double pieRadious = screenWidth * 0.1;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: screenHeight * 0.18,
          height: screenHeight * 0.18,
          child: PieChart(
            PieChartData(
              sections: _buildPieChartSections(),
              centerSpaceRadius: screenWidth * 0.07,
              sectionsSpace: 3,
            ),
          ),
        ),
        const SizedBox(width: 20),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LegendItem(color: Colors.blue, label: "Lead Achieved", ),
            LegendItem( color: Colors.orange, label: "Own Achieved"),
            LegendItem(color: Colors.green, label: "Sales Achieved"),
          ],
        ),
      ],
    );
  }

  List<PieChartSectionData> _buildPieChartSections() {
    return [
      PieChartSectionData(
        value: totalLead / leadTarget,
        color: const Color.fromRGBO(33, 150, 243, 1),
        title: '${((totalLead / leadTarget) * 100).toInt()}%',
        titleStyle:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        radius: pieRadious,
      ),
      PieChartSectionData(
        value: totalSales / salesTarget,
        color: Colors.green,
        title: '${((totalSales / salesTarget) * 100).toInt()}%',
        titleStyle:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        radius: pieRadious,
      ),
      PieChartSectionData(
        value: totalOwn / ownTarget,
        color: Colors.orange,
        title: '${((totalOwn / ownTarget) * 100).toInt()}%',
        titleStyle:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        radius: pieRadious,
      ),
    ];
  }
}

signwaveChart() {
  List<Color> gradientColors = [appColor1, appColor2];
  return AspectRatio(
    aspectRatio: 1.7,
    child: LineChart(
      LineChartData(
        minX: 0,
        maxY: 20,
        minY: 0,
        lineBarsData: [
          LineChartBarData(
              spots: const [
                FlSpot(0, 7),
                FlSpot(1, 10),
                FlSpot(2, 12),
                FlSpot(3, 8),
                FlSpot(4, 15),
                FlSpot(5, 5),
                FlSpot(6, 18),
                FlSpot(7, 14),
                FlSpot(8, 14),
              ],
              isCurved: true,
              color: Colors.teal,
              barWidth: 4,
              // belowBarData: BarAreaData(show: false),

              gradient: LinearGradient(
                colors: gradientColors,
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: gradientColors
                      .map((color) => color.withOpacity(0.3))
                      .toList(),
                ),
              )),
        ],
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 25,
              getTitlesWidget: (value, meta) {
                return Text(value.toInt().toString());
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const style = TextStyle(fontSize: 10);

                  switch (value.toInt()) {
                    case 1:
                      return const Text('1 Aug', style: style);
                    case 2:
                      return const Text('2 Aug', style: style);
                    case 3:
                      return const Text('3 Aug', style: style);
                    case 4:
                      return const Text('4 Aug', style: style);
                    case 5:
                      return const Text('5 Aug', style: style);
                    case 6:
                      return const Text('6 Aug', style: style);
                    case 7:
                      return const Text('7 Aug', style: style);
                    default:
                      return const Text('');
                  }
                }),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: true),
        gridData: const FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: 1,
          verticalInterval: 1,
          /* getDrawingHorizontalLine: (value) {
                      return const FlLine(
                        color: appColor1,
                        strokeWidth: 1,
                      );
                    },
                    getDrawingVerticalLine: (value) {
                      return const FlLine(
                        color: appColor2,
                        strokeWidth: 1,
                      );
                    }, */
        ),
      ),
    ),
  );
}
