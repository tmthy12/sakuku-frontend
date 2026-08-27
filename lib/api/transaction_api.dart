import 'package:intl/intl.dart';
import 'package:sakuku_desktop/api/api_client.dart';
import 'package:sakuku_desktop/models/summary_model.dart';
import 'package:sakuku_desktop/models/tierl_list_model.dart';
import 'package:sakuku_desktop/models/transaction_analytics_model.dart';
import 'package:sakuku_desktop/models/transactions_header_model.dart';

class TransactionApi {
  static const String baseUrl = "http://localhost:8000";

  static Future<TierListResponse> getTierList(String range) async {
    final response = await ApiClient.dio.get(
      "/transaction/tierlist",
      queryParameters: {
        "range": range,
      },
    );

    return TierListResponse.fromJson(response.data);
  }

  static Future<List<SummaryModel>> getSummary({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final res = await ApiClient.dio.get(
      "/transaction/summary",
      queryParameters: {
        "start": startDate.toIso8601String(),
        "end": endDate.toIso8601String(),
      },
    );
    return (res.data as List).map((e) => SummaryModel.fromJson(e)).toList();
  }

  // Future<dynamic> getTransactionDetail(int id) async {
  //   final token = await _session.getToken();

  //   if (token == null || token.isEmpty) {
  //     throw Exception("TRANSACTION DETAIL: TOKEN NOT FOUND");
  //   }

  //   final resp = await http.get(
  //     Uri.parse("$baseUrl/transaction/$id"),
  //     headers: {
  //       "Accept": "application/json",
  //       "Authorization": "Bearer $token",
  //     },
  //   );

  //   if (resp.statusCode != 200) {
  //     throw Exception(
  //       "GET TRANSACTION DETAIL FAILED: ${resp.statusCode} ${resp.body}",
  //     );
  //   }

  //   return jsonDecode(resp.body);
  // }

  Future<PaginatedTransac> getPaginatedTransac(
    int page,
    int limit, {
    DateTime? date,
  }) async {
    final resp = await ApiClient.dio.get("/transaction", queryParameters: {
      "page": page,
      "limit": limit,
      if (date != null) "date": DateFormat("yyyy/MM/dd").format(date),
    });
    return PaginatedTransac.fromJson(resp.data);
  }

  static Future<TransactionsAnalyticsModel> getTransactionAnalytics({
    required String rangeType,
    DateTime? start,
    DateTime? end,
  }) async {
    final query = {
      "range_type": rangeType,
    };

    if (rangeType == "custom") {
      query["start"] = DateFormat("yyyy-MM-dd").format(start!);
      query["end"] = DateFormat("yyyy-MM-dd").format(end!);
    }

    final resp = await ApiClient.dio.get(
      "/transaction/analytics",
      queryParameters: query,
    );

    return TransactionsAnalyticsModel.fromJson(resp.data);
  }
}
