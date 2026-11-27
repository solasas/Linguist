import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../progress_data.dart';

/// Articles read per day, last 14 days (fl_chart bar chart).
class ArticlesChart extends StatelessWidget {
  const ArticlesChart({super.key, required this.days});

  final List<DayStat> days;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final maxCount = days.fold<int>(0, (m, d) => d.count > m ? d.count : m);
    final top = (maxCount < 3 ? 3 : maxCount + 1).toDouble();
    return SizedBox(
      height: 180,
      child: BarChart(
        key: const Key('articles-chart'),
        BarChartData(
          maxY: top,
          alignment: BarChartAlignment.spaceAround,
          gridData: FlGridData(drawVerticalLine: false, horizontalInterval: 1,
              getDrawingHorizontalLine: (_) => FlLine(color: colors.outlineVariant, strokeWidth: 0.5)),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 24,
                getTitlesWidget: (value, meta) => SideTitleWidget(meta: meta, child: Text('${value.toInt()}')),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final i = value.toInt();
                  // label every other day, and always today
                  if (i < 0 || i >= days.length || (i.isOdd && i != days.length - 1)) {
                    return const SizedBox.shrink();
                  }
                  return SideTitleWidget(meta: meta, child: Text('${days[i].date.day}'));
                },
              ),
            ),
          ),
          barGroups: [
            for (var i = 0; i < days.length; i++)
              BarChartGroupData(x: i, barRods: [
                BarChartRodData(
                  toY: days[i].count.toDouble(),
                  width: 12,
                  color: i == days.length - 1 ? colors.primary : colors.primary.withValues(alpha: 0.6),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
              ]),
          ],
        ),
      ),
    );
  }
}
