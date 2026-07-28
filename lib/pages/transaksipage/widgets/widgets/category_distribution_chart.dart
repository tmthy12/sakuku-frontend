import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/transaction_analytics_model.dart';

import 'package:sakuku_desktop/providers/transactionListProvider.dart';

class CategoryDistributionChart extends StatelessWidget {
  const CategoryDistributionChart({super.key});

  static const List<Color> _colors = [
    Color(0xff2F80ED),
    Color(0xff27AE60),
    Color(0xffF2994A),
    Color(0xffEB5757),
    Color(0xff9B51E0),
    Color(0xff56CCF2),
    Color(0xff6FCF97),
    Color(0xffF2C94C),
    Color(0xffBB6BD9),
    Color(0xff219653),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionListProvider>();

    final analytics = provider.analytics;

    if (analytics == null || analytics.categoryDistribution.isEmpty) {
      return const Center(
        child: Text("No Data"),
      );
    }

    final categories = [
      ...analytics.categoryDistribution
    ];

    categories.sort(
      (a, b) => b.percentage.compareTo(a.percentage),
    );

    final topCategories = categories.take(4).toList();

    final othersPercentage = categories.skip(4).fold<double>(
          0,
          (sum, e) => sum + e.percentage,
        );

    if (othersPercentage > 0) {
      topCategories.add(
        CategoryDistributionModel(
          category: "Others",
          totalSales: 0,
          totalProfit: 0,
          totalQty: 0,
          transactionCount: 0,
          skuCount: 0,
          percentage: othersPercentage,
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: PieChart(
            PieChartData(
              centerSpaceRadius: 35,
              sectionsSpace: 1.7,
              sections: List.generate(
                topCategories.length,
                (index) {
                  final item = topCategories[index];

                  return PieChartSectionData(
                    value: item.percentage,
                    title: item.percentage >= 7 ? "${item.percentage.toStringAsFixed(0)}%" : "",
                    radius: 40,
                    color: item.category == "Others" ? Colors.grey : _colors[index % _colors.length],
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          flex: 2,
          child: ListView.separated(
            // physics: const NeverScrollableScrollPhysics(),
            itemCount: topCategories.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, index) {
              final item = topCategories[index];

              return _legendItem(
                item,
                item.category == "Others" ? Colors.grey : _colors[index % _colors.length],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _legendItem(
    CategoryDistributionModel item,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.category,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "${item.percentage.toStringAsFixed(1)}%",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 10,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
