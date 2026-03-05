import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';

enum ChartType { line, bar, pie }

class ChartCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final ChartType chartType;
  final List<double> data;
  final List<String> labels;
  final Color? color;

  const ChartCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.chartType = ChartType.line,
    required this.data,
    this.labels = const [],
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.gray800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.gray500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                chartType == ChartType.bar
                    ? Icons.bar_chart
                    : chartType == ChartType.pie
                        ? Icons.pie_chart
                        : Icons.show_chart,
                color: AppColors.gray400,
                size: 18,
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 124,
            child: _buildChart(),
          ),
        ],
      ),
    );
  }

  Widget _buildChart() {
    final chartColor = color ?? AppColors.primary;
    if (chartType == ChartType.bar) {
      return BarChart(
        BarChartData(
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) => const FlLine(
              color: AppColors.gray100,
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: labels.isNotEmpty,
                getTitlesWidget: (value, _) {
                  final idx = value.toInt();
                  if (idx < 0 || idx >= labels.length) return const SizedBox();
                  return Text(
                    labels[idx],
                    style: const TextStyle(fontSize: 10, color: AppColors.gray500),
                  );
                },
              ),
            ),
          ),
          barGroups: data.asMap().entries.map((e) {
            return BarChartGroupData(
              x: e.key,
              barRods: [
                BarChartRodData(
                  toY: e.value,
                  color: chartColor,
                  width: 16,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                )
              ],
            );
          }).toList(),
        ),
      );
    } else if (chartType == ChartType.pie) {
      return PieChart(
        PieChartData(
          sections: data.asMap().entries.map((e) {
            final colors = [
              AppColors.primary,
              AppColors.success,
              AppColors.warning,
              AppColors.danger,
              AppColors.info,
            ];
            return PieChartSectionData(
              value: e.value,
              color: colors[e.key % colors.length],
              radius: 50,
              titleStyle: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600),
              title: labels.isNotEmpty && e.key < labels.length
                  ? '${labels[e.key]}\n${e.value.toInt()}%'
                  : '${e.value.toInt()}%',
            );
          }).toList(),
          sectionsSpace: 2,
          centerSpaceRadius: 30,
        ),
      );
    } else {
      // Line chart
      final spots = data.asMap().entries
          .map((e) => FlSpot(e.key.toDouble(), e.value))
          .toList();
      return LineChart(
        LineChartData(
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) => const FlLine(
              color: AppColors.gray100,
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: labels.isNotEmpty,
                getTitlesWidget: (value, _) {
                  final idx = value.toInt();
                  if (idx < 0 || idx >= labels.length) return const SizedBox();
                  return Text(
                    labels[idx],
                    style: const TextStyle(fontSize: 10, color: AppColors.gray500),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: chartColor,
              barWidth: 2.5,
              belowBarData: BarAreaData(
                show: true,
                color: chartColor.withOpacity(0.1),
              ),
              dotData: const FlDotData(show: false),
            ),
          ],
        ),
      );
    }
  }
}
