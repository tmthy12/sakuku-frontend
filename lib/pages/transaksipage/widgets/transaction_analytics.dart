import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/transaction_analytics_model.dart';
import 'package:sakuku_desktop/pages/transaksipage/widgets/widgets/category_distribution_chart.dart';
import 'package:sakuku_desktop/pages/transaksipage/widgets/widgets/hour_sales_chart.dart';
import 'package:sakuku_desktop/pages/transaksipage/widgets/widgets/trend_sales.dart';
import 'package:sakuku_desktop/providers/transactionListProvider.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';
import 'package:intl/intl.dart';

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
          // child: CircularProgressIndicator(),
          );
    }

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPerformanceHeader(provider, context),
          const SizedBox(height: 20),
          Expanded(
            child: _buildCharts(totalSales, transactionCount, trendSales, provider.selectedPeriod),
          ),
          const SizedBox(height: 18),
          _buildBottomMetrics(
            analytics,
            provider.selectedPeriod,
          ),
        ],
      ),
    );
  }
}

Widget _buildPerformanceHeader(provider, BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Performa Penjualan",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (provider.selectedPeriod == AnalyticsPeriod.custom && provider.customStartDate != null && provider.customEndDate != null) ...[
            const SizedBox(height: 4),
            Text(
              "${DateFormat("dd MMM").format(provider.customStartDate!)}"
              " - "
              "${DateFormat("dd MMM yyyy").format(provider.customEndDate!)}",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ],
      ),
      _buildRangeSelector(provider, context),
    ],
  );
}

Widget _buildRangeSelector(provider, BuildContext context) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      _rangeChip(
        context: context,
        title: "Hari Ini",
        period: AnalyticsPeriod.today,
        selected: provider.selectedPeriod == AnalyticsPeriod.today,
      ),
      const SizedBox(width: 8),
      _rangeChip(
        context: context,
        title: "7 Hari",
        period: AnalyticsPeriod.week,
        selected: provider.selectedPeriod == AnalyticsPeriod.week,
      ),
      const SizedBox(width: 8),
      _rangeChip(
        context: context,
        title: "30 Hari",
        period: AnalyticsPeriod.month,
        selected: provider.selectedPeriod == AnalyticsPeriod.month,
      ),
      const SizedBox(width: 8),
      _rangeChip(
        context: context,
        title: "Custom",
        period: AnalyticsPeriod.custom,
        selected: provider.selectedPeriod == AnalyticsPeriod.custom,
      ),
    ],
  );
  // );
}

Widget _rangeChip({
  required BuildContext context,
  required String title,
  required AnalyticsPeriod period,
  required bool selected,
}) {
  return InkWell(
    onTap: () async {
      final provider = context.read<TransactionListProvider>();

      if (period == AnalyticsPeriod.custom) {
        final range = await showDateRangePicker(
          context: context,
          firstDate: DateTime(2020),
          lastDate: DateTime.now(),
          initialDateRange: DateTimeRange(
            start: DateTime.now().subtract(const Duration(days: 6)),
            end: DateTime.now(),
          ),
          builder: (context, child) {
            return Center(
              child: SizedBox(
                width: 600,
                height: 450,
                child: Material(
                  borderRadius: BorderRadius.circular(20),
                  clipBehavior: Clip.antiAlias,
                  child: child!,
                ),
              ),
            );
          },
        );

        if (range == null) return;

        provider.changePeriod(
          AnalyticsPeriod.custom,
          start: range.start,
          end: range.end,
        );
      } else {
        provider.changePeriod(period);
      }
    },
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: selected ? const Color(0xff2F80ED) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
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

Widget _buildBottomMetrics(
  TransactionsAnalyticsModel analytics,
  AnalyticsPeriod period,
) {
  final summary = analytics.transactionSummary;

  return Row(
    children: [
      Expanded(
        child: _metricCard(
          title: "Rata-rata per Transaksi",
          value: rupiah(summary.averageTransaction),
          icon: Icons.payments_outlined,
          growth: analytics.growthModel?.averageTransaction ?? 0,
          comparisonText: period.comparisonLabel,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _metricCard(
          title: "Produk Terjual",
          value: "${summary.totalSellingQty} pcs",
          icon: Icons.inventory_2_outlined,
          growth: analytics.growthModel?.totalSellingQtyGrowth ?? 0,
          comparisonText: period.comparisonLabel,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _metricCard(
          title: "Total Transaksi",
          value: "${summary.transactionCount}",
          icon: Icons.receipt_long_outlined,
          growth: analytics.growthModel?.transactionGrowth ?? 0,
          comparisonText: period.comparisonLabel,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _metricCard(
          title: "Total Profit",
          value: rupiah(summary.totalProfit),
          icon: Icons.account_balance_wallet_outlined,
          growth: analytics.growthModel?.totalProfitGrowth ?? 0,
          comparisonText: period.comparisonLabel,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _metricCard(
          title: "Total Penjualan",
          value: rupiah(summary.totalSales),
          icon: Icons.trending_up,
          growth: analytics.growthModel?.salesGrowth ?? 0,
          comparisonText: period.comparisonLabel,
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
  required String comparisonText,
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
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                comparisonText,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade500,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

extension AnalyticsPeriodExtension on AnalyticsPeriod {
  String get comparisonLabel {
    switch (this) {
      case AnalyticsPeriod.today:
        return "vs kemarin";

      case AnalyticsPeriod.week:
        return "vs minggu lalu";

      case AnalyticsPeriod.month:
        return "vs bulan lalu";

      case AnalyticsPeriod.custom:
        return "vs periode lalu";
    }
  }
}
