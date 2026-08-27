import 'package:dio/dio.dart';
import 'package:sakuku_desktop/api/api_client.dart';
import 'package:sakuku_desktop/models/capital_model.dart';
import 'package:sakuku_desktop/models/dead_stock_model.dart';
import 'package:sakuku_desktop/models/highlight_update_model.dart';
import 'package:sakuku_desktop/models/low_stock.dart';
import 'package:sakuku_desktop/models/new_produk_model.dart';
import 'package:sakuku_desktop/models/promo_model.dart';
import 'package:sakuku_desktop/models/promo_result_model.dart';
import 'package:sakuku_desktop/models/summary_weekly.dart';

class DashboardService {
  final Dio dio = Dio(BaseOptions(baseUrl: "http://localhost:8000"));

  Future<LowStockResp> getLowStock() async {
    final resp = await ApiClient.dio.get("/products/low-stock");
    return LowStockResp.fromJson(resp.data);
  }

  Future<List<HighlightUpdateModel>> getUpdateStatus() async {
    final resp = await ApiClient.dio.get("/snapshot/status");
    final List list = resp.data;

    return list.map((e) => HighlightUpdateModel.fromJson(e)).toList();
  }

  Future<List<DeadStockModel>> velocityProduct() async {
    try {
      final resp = await ApiClient.dio.get(
        "/transaction/velocity-product",
      );
      final List list = resp.data;
      return list.map((e) => DeadStockModel.fromJson(e)).toList();
    } on DioException catch (e) {
      print("🔥 DEADSTOCK STATUS: ${e.response?.statusCode}");
      print("🔥 DEADSTOCK BODY: ${e.response?.data}");
      print("🔥 DEADSTOCK REQUEST HEADERS: ${e.requestOptions.headers}");
      rethrow;
    }
  }

  Future<List<NewProdukModel>> getNewProduk() async {
    final resp = await ApiClient.dio.get("/snapshot/newproduct");
    final List list = resp.data;
    return list.map((e) => NewProdukModel.fromJson(e)).toList();
  }

  Future<PromoModel> getPromoModel() async {
    final resp = await ApiClient.dio.get("/products/promo");
    return PromoModel.fromJson(resp.data);
  }

  Future<CapitalModel> getCapitalAlert() async {
    final response = await ApiClient.dio.get(
      '/products/capital-alert',
    );

    return CapitalModel.fromJson(response.data);
  }

  Future<List<ProductPromoResult>> getResultPromo() async {
    final resp = await ApiClient.dio.get(
      '/products/promo-result',
    );
    final List list = resp.data;
    return list.map((e) => ProductPromoResult.fromJson(e)).toList();
  }

  Future<SummaryWeekly> getSummaryModel() async {
    final resp = await ApiClient.dio.get("/summary/weekly");
    return SummaryWeekly.fromJson(resp.data);
  }
}
