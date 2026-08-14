import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/providers/transactionListProvider.dart';

class HourSalesChart extends StatelessWidget {
  const HourSalesChart({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionListProvider>();

    final hourly = provider.analytics?.hourlySales ?? [];

    // Loading / No Data
    final analytics = provider.analytics;

    if (analytics == null) {
      return const Center(
        child: Text("Belum ada data"),
      );
    }

    if (analytics.hourlySales.isEmpty) {
      return const Center(
        child: Text("Belum ada data"),
      );
    }

    final maxTransaction = hourly.map((e) => e.transactionCount).reduce((a, b) => a > b ? a : b);
    final interval = maxTransaction <= 5 ? 1.0 : (maxTransaction / 5).ceilToDouble();

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: maxTransaction == 0 ? 10 : maxTransaction * 1.2,
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: interval,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: Colors.grey.withOpacity(.12),
              strokeWidth: 1,
            );
          },
        ),
        titlesData: FlTitlesData(
          show: true,
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              minIncluded: true,
              maxIncluded: false,
              showTitles: true,
              reservedSize: 24,
              interval: interval,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xff8F95A3),
                  ),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              reservedSize: 28,
              getTitlesWidget: (value, meta) {
                const visibleHours = [
                  0,
                  6,
                  12,
                  18,
                  23
                ];

                if (!visibleHours.contains(value.toInt())) {
                  return const SizedBox();
                }

                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    "${value.toInt().toString().padLeft(2, '0')}:00",
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xff8F95A3),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: hourly.map((item) {
          return BarChartGroupData(
            x: item.hour,
            barRods: [
              BarChartRodData(
                toY: item.transactionCount.toDouble(),
                width: 9,
                color: const Color(0xff2F80ED),
                borderRadius: BorderRadius.circular(2),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
