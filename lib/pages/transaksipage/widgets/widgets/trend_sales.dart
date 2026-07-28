import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:sakuku_desktop/models/transaction_analytics_model.dart';
import 'package:sakuku_desktop/providers/transactionListProvider.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class TrendSales extends StatelessWidget {
  final List<TransactionTrend> trends;
  final AnalyticsPeriod period;
  const TrendSales({
    super.key,
    required this.trends,
    required this.period,
  });

  @override
  Widget build(BuildContext context) {
    if (trends.isEmpty) {
      return const Center(
        child: Text("No Data"),
      );
    }
    final spots = trends.asMap().entries.map((e) {
      return FlSpot(
        e.key.toDouble(),
        e.value.totalSales,
      );
    }).toList();

    final maxSales = trends.map((e) => e.totalSales).reduce((a, b) => a > b ? a : b);
    final interval = maxSales <= 0 ? 20 : (maxSales / 5).ceilToDouble();

    int labelInterval;

    switch (period) {
      case AnalyticsPeriod.today:
        labelInterval = 1;
        break;

      case AnalyticsPeriod.week:
        labelInterval = 1;
        break;

      case AnalyticsPeriod.month:
        labelInterval = 5;
        break;

      case AnalyticsPeriod.custom:
        labelInterval = 7;
        break;
    }
    return LineChart(
      LineChartData(
        minX: 0,
        maxX: (trends.length - 1).toDouble(),
        minY: 0,
        maxY: maxSales == 0 ? 100 : maxSales * 1.2,

        // Hilangkan border
        borderData: FlBorderData(show: false),

        // Grid tipis
        gridData: FlGridData(
          // show: false,
          drawVerticalLine: false,
          horizontalInterval: interval.toDouble(),
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: Colors.grey.withOpacity(.15),
              strokeWidth: 1,
            );
          },
        ),

        // Label bawah
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              interval: labelInterval.toDouble(),
              getTitlesWidget: (value, meta) {
                final index = value.toInt();

                if (index % labelInterval != 0 && index != trends.length - 1) {
                  return const SizedBox.shrink();
                }

                if (index >= trends.length) {
                  return const SizedBox();
                }

                final date = trends[index].date;

                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    date != null ? "${date.day}" : "-",
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // Touch
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                final trend = trends[spot.x.toInt()];

                return LineTooltipItem(
                  "${trend.date?.day}/${trend.date?.month}\n"
                  "${rupiah(trend.totalSales)}",
                  const TextStyle(
                    color: Colors.white,
                  ),
                );
              }).toList();
            },
          ),
        ),

        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: const Color(0xff2F80ED),
            barWidth: 1.5,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, precent, bar, index) {
                return FlDotCirclePainter(
                  radius: 4,
                  color: Colors.white,
                  strokeWidth: 1.5,
                  strokeColor: const Color(0xff2F80ED),
                );
              },
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xff2F80ED).withOpacity(.25),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
