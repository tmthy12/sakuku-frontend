import 'package:flutter/material.dart';
import 'package:sakuku_desktop/api/transaction_api.dart';
import 'package:sakuku_desktop/models/summary_model.dart';
import 'package:sakuku_desktop/models/transaction_analytics_model.dart';
import '../models/transactions_header_model.dart';

class TransactionListProvider with ChangeNotifier {
  DateTime? filterDate;
  List<TransactionHeaderModel> transactions = [];
  int page = 1;
  final int limit = 50;
  final TransactionApi _transactionApi = TransactionApi();

  bool isLoading = false;
  bool hasMore = true;
  bool isPaging = false; // KHUSUS transaksi list
  bool isSummaryLoading = false;
  bool isLoadingAnalytics = false;
  DateTime? customStartDate;
  DateTime? customEndDate;
  // SummaryModel? dailySummary;
  List<SummaryModel> dailySummary = [];
  TransactionsAnalyticsModel? analytics;
  AnalyticsPeriod selectedPeriod = AnalyticsPeriod.today;

  Future<void> loadInitial({DateTime? filteredDate}) async {
    page = 1;
    hasMore = true;
    filterDate = filteredDate;
    transactions.clear();
    notifyListeners();

    await loadNextPage();
  }

  Future<void> loadNextPage() async {
    if (isPaging || !hasMore) return;

    isPaging = true;
    notifyListeners();

    final resp = await _transactionApi.getPaginatedTransac(
      page,
      limit,
      date: filterDate,
    );

    if (resp.data.isEmpty) {
      hasMore = false;
      isPaging = false;
      notifyListeners();
      return;
    }

    transactions.addAll(resp.data);
    page++;
    hasMore = resp.hasMore;

    isPaging = false;
    notifyListeners();
  }

  Future<void> resetAndLoad({DateTime? filteredDate}) async {
    isPaging = false;
    hasMore = true;
    page = 1;

    filterDate = filteredDate;

    transactions.clear();
    notifyListeners();

    await loadNextPage();
  }

  Future<void> loadDailySummary(DateTime start, DateTime end) async {
    isSummaryLoading = true;
    notifyListeners();

    try {
      dailySummary = await TransactionApi.getSummary(
        startDate: start,
        endDate: end,
      );
    } catch (e) {
      print(e);
    } finally {
      isSummaryLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadTransactionAnalytics() async {
    await changePeriod(selectedPeriod);
  }

  Future<void> changePeriod(
    AnalyticsPeriod period, {
    DateTime? start,
    DateTime? end,
  }) async {
    selectedPeriod = period;

    if (period == AnalyticsPeriod.custom) {
      customStartDate = start;
      customEndDate = end;
    } else {
      customStartDate = null;
      customEndDate = null;
    }

    isLoadingAnalytics = true;
    notifyListeners();

    try {
      analytics = await TransactionApi.getTransactionAnalytics(
        rangeType: period.apiValue,
        start: period == AnalyticsPeriod.custom ? start : null,
        end: period == AnalyticsPeriod.custom ? end : null,
      );
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoadingAnalytics = false;
      notifyListeners();
    }
  }
}

enum AnalyticsPeriod {
  today,
  week,
  month,
  custom,
}

extension AnalyticsPeriodExt on AnalyticsPeriod {
  String get apiValue {
    switch (this) {
      case AnalyticsPeriod.today:
        return "today";
      case AnalyticsPeriod.week:
        return "week";
      case AnalyticsPeriod.month:
        return "month";
      case AnalyticsPeriod.custom:
        return "custom";
    }
  }
}
