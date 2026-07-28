import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/transaction_analytics_model.dart';
import 'package:sakuku_desktop/pages/transaksipage/widgets/widgets/category_distribution_chart.dart';
import 'package:sakuku_desktop/pages/transaksipage/widgets/widgets/hour_sales_chart.dart';
import 'package:sakuku_desktop/pages/transaksipage/widgets/widgets/trend_sales.dart';
import 'package:sakuku_desktop/providers/transactionListProvider.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class TransactionAnalyticsCard extends StatefulWidget {
  const TransactionAnalyticsCard({super.key});

  @override
  State<TransactionAnalyticsCard> createState() => _TransactionAnalyticsCardState();
}

class _TransactionAnalyticsCardState extends State<TransactionAnalyticsCard> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionListProvider>();

    final analytics = provider.analytics;

    final totalSales = analytics?.transactionSummary.totalSales ?? 0;
    final transactionCount = analytics?.transactionSummary.transactionCount ?? 0;
    final trendSales = analytics?.transactionTrend ?? [];

    if (analytics == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPerformanceHeader(provider),
          const SizedBox(height: 20),
          Expanded(
            child: _buildCharts(totalSales, transactionCount, trendSales, provider.selectedPeriod),
          ),
          const SizedBox(height: 18),
          _buildBottomMetrics(analytics),
        ],
      ),
    );
  }
}

Widget _buildPerformanceHeader(provider) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Text(
        "Performa Penjualan",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      _buildRangeSelector(provider),
    ],
  );
}

Widget _buildRangeSelector(provider) {
  // return Container(
  //   decoration: BoxDecoration(
  //     color: Colors.white,
  //     borderRadius: BorderRadius.circular(12),
  //     border: Border.all(
  //       color: Colors.grey.shade300,
  //     ),
  //   ),
  // child:
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      _rangeChip(
        "Hari Ini",
        provider.selectedPeriod == AnalyticsPeriod.today,
        () {
          provider.changePeriod(
            AnalyticsPeriod.today,
          );
        },
      ),
      const SizedBox(width: 8),
      _rangeChip(
        "7 Hari",
        provider.selectedPeriod == AnalyticsPeriod.week,
        () {
          provider.changePeriod(
            AnalyticsPeriod.week,
          );
        },
      ),
      const SizedBox(width: 8),
      _rangeChip(
        "30 Hari",
        provider.selectedPeriod == AnalyticsPeriod.month,
        () {
          provider.changePeriod(
            AnalyticsPeriod.month,
          );
        },
      ),
    ],
  );
  // );
}

Widget _rangeChip(
  String title,
  bool selected,
  VoidCallback onTap,
) {
  const Color primaryColor = Color(0xFF2563EB);
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: selected ? primaryColor : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? primaryColor : Colors.grey.shade300,
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black87,
        ),
      ),
    ),
  );
}

Widget _buildCharts(
  double totalSales,
  transactionCount,
  trendSales,
  AnalyticsPeriod period,
) {
  return Row(
    children: [
      Expanded(
        child: _chartCard(
          title: "Penjualan by Kategori",
          subtitle: "Total: ${rupiah(totalSales)}",
          child: const CategoryDistributionChart(),
        ),
      ),
      const SizedBox(width: 18),
      Expanded(
        child: _chartCard(
          title: "Penjualan (Trend)",
          subtitle: "Total: ${rupiah(totalSales)}",
          child: TrendSales(
            trends: trendSales,
            period: period,
          ),
          // child: const Text("belum ada data")
        ),
      ),
      const SizedBox(width: 18),
      Expanded(
        child: _chartCard(
          title: "Transaksi per Jam",
          subtitle: "Total: $transactionCount Transaksi",
          child: const HourSalesChart(),
        ),
      ),
    ],
  );
}

Widget _chartCard({
  required String title,
  required String subtitle,
  required Widget child,
}) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: Colors.grey.shade300,
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: child,
        ),
      ],
    ),
  );
}

Widget _buildBottomMetrics(TransactionsAnalyticsModel analytics) {
  final summary = analytics.transactionSummary;

  return Row(
    children: [
      Expanded(
        child: _metricCard(
          title: "Rata-rata per Transaksi",
          value: rupiah(summary.averageTransaction),
          icon: Icons.payments_outlined,
          growth: analytics.growthModel.averageTransaction,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _metricCard(
          title: "Produk Terjual",
          value: "${summary.totalSellingQty} pcs",
          icon: Icons.inventory_2_outlined,
          growth: analytics.growthModel.totalSellingQtyGrowth,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _metricCard(
          title: "Total Transaksi",
          value: "${summary.transactionCount}",
          icon: Icons.receipt_long_outlined,
          growth: analytics.growthModel.transactionGrowth,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _metricCard(
          title: "Total Profit",
          value: rupiah(summary.totalProfit),
          icon: Icons.account_balance_wallet_outlined,
          growth: analytics.growthModel.totalProfitGrowth,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _metricCard(
          title: "Total Penjualan",
          value: rupiah(summary.totalSales),
          icon: Icons.trending_up,
          growth: analytics.growthModel.salesGrowth,
        ),
      ),
    ],
  );
}

Widget _metricCard({
  required String title,
  required String value,
  required IconData icon,
  required num growth,
}) {
  final bool isPositive = growth >= 0;
  const Color primaryColor = Color(0xFF2563EB);

  return Container(
    height: 110,
    padding: const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 14,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: Colors.grey.shade300,
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 18,
                color: primaryColor,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
              ),
            ),
          ],
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(
              isPositive ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
              size: 14,
              color: isPositive ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 3),
            Text(
              "${growth.abs().toStringAsFixed(1)}%",
              style: TextStyle(
                color: isPositive ? Colors.green : Colors.red,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              "vs kemarin",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
