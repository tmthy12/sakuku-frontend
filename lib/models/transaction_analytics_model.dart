class TransactionsAnalyticsModel {
  final List<CategoryDistributionModel> categoryDistribution;
  final List<HourlySalesModel> hourlySales;
  final PeakHourModel? peakHourModel;
  final TransactionSummaryModel transactionSummary;
  final ComparisonModel comparisonModel;
  final GrowthModel? growthModel;
  final List<TransactionTrend> transactionTrend;

  TransactionsAnalyticsModel({
    required this.categoryDistribution,
    required this.hourlySales,
    this.peakHourModel,
    required this.transactionSummary,
    required this.comparisonModel,
    this.growthModel,
    required this.transactionTrend,
  });

  factory TransactionsAnalyticsModel.fromJson(Map<String, dynamic> json) {
    return TransactionsAnalyticsModel(
      categoryDistribution: (json['category_distribution'] as List).map((e) => CategoryDistributionModel.fromJson(e)).toList(),
      hourlySales: (json["hourly_sales"] as List).map((e) => HourlySalesModel.fromJson(e)).toList(),
      peakHourModel: json['peak_hour'] != null ? PeakHourModel.fromJson(json['peak_hour']) : null,
      transactionSummary: TransactionSummaryModel.fromJson(json['transaction_summary']),
      comparisonModel: ComparisonModel.fromJson(json['transaction_summary']['comparison']),
      growthModel: json['transaction_summary']['growth'] != null ? GrowthModel.fromJson(json['transaction_summary']['growth']) : null,
      transactionTrend: (json['transaction_trend'] as List).map((e) => TransactionTrend.fromJson(e)).toList(),
    );
  }
}

class CategoryDistributionModel {
  final String category;
  final double totalSales;
  final double totalProfit;
  final int totalQty;
  final int transactionCount;
  final int skuCount;
  final double percentage;

  CategoryDistributionModel({
    required this.category,
    required this.totalSales,
    required this.totalProfit,
    required this.totalQty,
    required this.transactionCount,
    required this.skuCount,
    required this.percentage,
  });

  factory CategoryDistributionModel.fromJson(Map<String, dynamic> json) {
    return CategoryDistributionModel(
      category: json['category'],
      totalSales: (json['total_sales'] as num).toDouble(),
      totalProfit: (json['total_profit'] as num).toDouble(),
      totalQty: json['total_qty'],
      transactionCount: json['transaction_count'],
      skuCount: json['sku_count'],
      percentage: (json['percentage'] as num).toDouble(),
    );
  }
}

class HourlySalesModel {
  final int hour;
  final String label;
  final double sales;
  final int transactionCount;

  HourlySalesModel({
    required this.hour,
    required this.label,
    required this.sales,
    required this.transactionCount,
  });

  factory HourlySalesModel.fromJson(Map<String, dynamic> json) {
    return HourlySalesModel(
      hour: json['hour'],
      label: json['label'],
      sales: (json['sales'] as num).toDouble(),
      transactionCount: json['transaction_count'],
    );
  }
}

class PeakHourModel {
  final int hour;
  final String label;
  final double sales;
  final int transactionCount;

  PeakHourModel({
    required this.hour,
    required this.label,
    required this.sales,
    required this.transactionCount,
  });
  factory PeakHourModel.fromJson(Map<String, dynamic> json) {
    return PeakHourModel(
      hour: json['hour'],
      label: json['label'],
      sales: (json['sales'] as num).toDouble(),
      transactionCount: json['transaction_count'],
    );
  }
}

class TransactionSummaryModel {
  final double totalSales;
  final int transactionCount;
  final double averageTransaction;
  final int totalSellingQty;
  final double totalProfit;

  TransactionSummaryModel({
    required this.totalSales,
    required this.transactionCount,
    required this.averageTransaction,
    required this.totalSellingQty,
    required this.totalProfit,
  });

  factory TransactionSummaryModel.fromJson(Map<String, dynamic> json) {
    return TransactionSummaryModel(
      totalSales: (json['total_sales'] as num).toDouble(),
      transactionCount: json['transaction_count'],
      averageTransaction: (json['average_transaction_value'] as num).toDouble(),
      totalSellingQty: json['total_selling_qty'],
      totalProfit: (json['total_profit'] as num).toDouble(),
    );
  }
}

class ComparisonModel {
  final double previousTotalSales;
  final int previousTransactionCount;
  final double previousAverageTransaction;
  final int previousTotalQty;

  ComparisonModel({
    required this.previousTotalSales,
    required this.previousTransactionCount,
    required this.previousAverageTransaction,
    required this.previousTotalQty,
  });

  factory ComparisonModel.fromJson(Map<String, dynamic> json) {
    return ComparisonModel(
      previousTotalSales: (json['previous_total_sales'] as num).toDouble(),
      previousTransactionCount: json["previous_transaction_count"],
      previousAverageTransaction: (json["previous_average_transaction_value"] as num).toDouble(),
      previousTotalQty: json["previous_total_selling_qty"],
    );
  }
}

class GrowthModel {
  final num? salesGrowth;
  final num? transactionGrowth;
  final num? averageTransaction;
  final num? totalSellingQtyGrowth;
  final num? totalProfitGrowth;

  GrowthModel({
    this.salesGrowth,
    this.transactionGrowth,
    this.averageTransaction,
    this.totalSellingQtyGrowth,
    this.totalProfitGrowth,
  });

  factory GrowthModel.fromJson(Map<String, dynamic> json) {
    return GrowthModel(
      salesGrowth: json["sales_growth"],
      transactionGrowth: json["transaction_growth"],
      averageTransaction: json["average_transaction_growth"],
      totalSellingQtyGrowth: json["total_selling_qty_growth"],
      totalProfitGrowth: json["total_profit_growth"],
    );
  }
}

class TransactionTrend {
  final DateTime? date;
  final double totalSales;
  final int transactionCount;
  final int totalQty;
  final double totalProfit;

  TransactionTrend({
    required this.date,
    required this.totalSales,
    required this.totalQty,
    required this.transactionCount,
    required this.totalProfit,
  });

  factory TransactionTrend.fromJson(Map<String, dynamic> json) {
    return TransactionTrend(
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      totalSales: (json['total_sales'] as num).toDouble(),
      transactionCount: json['transaction_count'],
      totalQty: json['total_qty'],
      totalProfit: (json['total_profit'] as num).toDouble(),
    );
  }
}
