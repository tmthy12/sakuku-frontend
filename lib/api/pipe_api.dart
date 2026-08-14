import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_create.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_response.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_update.dart';
import 'package:sakuku_desktop/models/business/setup/business_finance_model.dart';
import 'package:sakuku_desktop/models/business/response/business_finance_response_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_profile_model.dart';
import 'package:sakuku_desktop/models/business/response/business_profile_response_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_setting_model.dart';
import 'package:sakuku_desktop/models/business/response/business_setting_response_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_setup_request.dart';
import 'package:sakuku_desktop/models/business/response/business_setup_response.dart';
import 'package:sakuku_desktop/models/capital_model.dart';
import 'package:sakuku_desktop/models/create_promo_model.dart';
import 'package:sakuku_desktop/models/dead_stock_model.dart';
import 'package:sakuku_desktop/models/highlight_update_model.dart';
import 'package:sakuku_desktop/models/low_stock.dart';
import 'package:sakuku_desktop/models/new_produk_model.dart';
import 'package:sakuku_desktop/models/promo_result_model.dart';
import 'package:sakuku_desktop/models/restock_model.dart';
import 'package:sakuku_desktop/models/summary_model.dart';
import 'package:sakuku_desktop/models/summary_weekly.dart';
import 'package:sakuku_desktop/models/transaction_analytics_model.dart';
import 'package:sakuku_desktop/models/transactions_header_model.dart';
import 'package:sakuku_desktop/models/update_meta_model.dart';
import 'package:sakuku_desktop/pages/auth/models/login_response.dart';
import 'package:sakuku_desktop/pages/auth/models/user_model.dart';
import 'package:sakuku_desktop/services/auth/auth_session_storage.dart';
import '../models/produk_model.dart';
import '../models/tierl_list_model.dart';
import 'package:intl/intl.dart';
import '../models/insight_produk_model.dart';
import '../models/promo_model.dart';

final dio = Dio(BaseOptions(
  baseUrl: "http://127.0.0.1:8000",
  connectTimeout: const Duration(seconds: 5),
  receiveTimeout: const Duration(seconds: 5),
));

final String baseUrl = "http://localhost:8000";

Future<int> fetchTotalProduk() async {
  final response = await http.get(Uri.parse("$baseUrl/products/produk/total"));

  if (response.statusCode == 200) {
    final jsonData = jsonDecode(response.body);
    return jsonData["total"] ?? 0; //
  } else {
    throw Exception("Gagal fetch total produk");
  }
}

Future<PaginatedProduct> getPaginated(
  int page,
  int limit, {
  String search = "",
  String? category,
  String? movement,
  bool lowStock = false,
  bool isPromo = false,
  bool isRestock = false,
  bool isNewProduct = false,
}) async {
  final queryParams = {
    'page': page.toString(),
    'limit': limit.toString(),
    'search': search,
    if (category != null && category.isNotEmpty && category != 'All') 'category': category,
    if (movement != null && movement.isNotEmpty && movement != 'All') 'movement': movement,
    if (lowStock) 'low_stock': 'true',
    if (isPromo) 'is_promo': 'true',
    if (isRestock) 'is_restock': 'true',
    if (isNewProduct) 'is_new_produk': 'true',
  };

  final uri = Uri.parse('$baseUrl/products/get_paginated_product').replace(
    queryParameters: queryParams,
  );

  final resp = await http.get(uri);

  if (resp.statusCode != 200) {
    throw Exception('Failed to load products');
  }

  return PaginatedProduct.fromJson(jsonDecode(resp.body));
}

Future<bool> apiImportExcel(String filePath) async {
  var request = http.MultipartRequest(
    "POST",
    Uri.parse("http://localhost:8000/products/update-products-excel"),
  );

  request.files.add(
    await http.MultipartFile.fromPath("file", filePath),
  );

  var response = await request.send();
  return response.statusCode == 200;
}

class ProductAPI {
  static Future<String?> addProduct({
    required String nama,
    required String jenis,
    required String netto,
    required double hargaBeli,
    required double hargaJual,
    required double marginPersen,
    required int stok,
  }) async {
    final response = await http.post(Uri.parse("http://127.0.0.1:8000/products/"),
        headers: {
          "Content-type": "application/json"
        },
        body: jsonEncode(
          {
            "Nama_produk": nama,
            "Jenis_produk": jenis,
            "NETTO": netto,
            "Harga_beli": hargaBeli,
            "Harga_jual": hargaJual.isNaN ? null : hargaJual,
            "Margin_persen": marginPersen,
            "Jumlah_produk": stok,
          },
        ));

    print("BODY   : ${response.body}");
    print("STATUS : ${response.statusCode}");

    final data = jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return null; // success
    } else {
      return data["detail"] ?? "Failed to add product";
    }
  }

  Future<bool> createPromo({
    required CreatePromoRequest request,
  }) async {
    final response = await dio.post(
      "/products/product-promo",
      data: request.toJson(),
    );

    return response.statusCode == 200;
  }
}

Future<bool> updateProduct(String kodeProduk, UpdateMetaModel request) async {
  final url = Uri.parse("http://127.0.0.1:8000/products/$kodeProduk/edit");

  final response = await http.put(
    url,
    headers: {
      "Content-Type": "application/json"
    },
    body: jsonEncode(request.toJson()),
  );

  print("Status: ${response.statusCode}");
  print("Response: ${response.body}");

  return response.statusCode == 200;
}

Future<bool> restockProduct(String kodeProduk, RestockRequest request) async {
  final url = Uri.parse(
    "http://127.0.0.1:8000/products/$kodeProduk/restock",
  );

  final response = await http.put(
    url,
    headers: {
      "Content-Type": "application/json"
    },
    body: jsonEncode(request.toJson()),
  );

  return response.statusCode == 200;
}

class TransactionApi {
  static Future<List<SummaryModel>> getSummary({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final res = await dio.get(
      "/transaction/summary",
      queryParameters: {
        "start": startDate.toIso8601String(),
        "end": endDate.toIso8601String(),
      },
    );
    return (res.data as List).map((e) => SummaryModel.fromJson(e)).toList();
  }

  static Future<dynamic> getTransactionDetail(int id) async {
    final res = await dio.get("/transactions/$id");
    return res.data;
  }

  static Future<PaginatedTransac> getPaginatedTransac(int page, int limit, {DateTime? date}) async {
    final dateParam = date != null ? "&date=${DateFormat('yyyy-MM-dd').format(date)}" : "";

    final url = "$baseUrl/transaction?page=$page&limit=$limit$dateParam";

    final resp = await http.get(Uri.parse(url));

    return PaginatedTransac.fromJson(jsonDecode(resp.body));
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

    final resp = await dio.get(
      "/transaction/analytics",
      queryParameters: query,
    );

    return TransactionsAnalyticsModel.fromJson(resp.data);
  }
}

class TierListApi {
  static final dio = Dio(BaseOptions(baseUrl: "http://localhost:8000"));

  // RANGE DATE
  static Future<TierListResponse> getTierList(String range) async {
    final response = await dio.get(
      "/transaction/tierlist",
      queryParameters: {
        "range": range
      },
    );

    return TierListResponse.fromJson(response.data);
  }

  // ALL TIME
  static Future<List<tierListItem>> getTierListAllTime() async {
    final res = await dio.get("/transaction/tierlist/all");

    return (res.data as List).map((e) => tierListItem.fromJson(e)).toList();
  }
}

class ProductInsightService {
  final Dio dio = Dio(BaseOptions(baseUrl: "http://localhost:8000"));

  Future<ProductInsightResponse> fetchInsight(int productId) async {
    try {
      final res = await dio.get("/products/insight/$productId");
      // print("🔥 RAW RESPONSE: ${res.data}");

      if (res.statusCode == 200) {
        return ProductInsightResponse.fromJson(res.data);
      } else {
        throw Exception("Server error");
      }
    } catch (e) {
      throw Exception("Gagal memuat insight: $e");
    }
  }
}

class DashboardService {
  final Dio dio = Dio(BaseOptions(baseUrl: "http://localhost:8000"));

  Future<LowStockResp> getLowStock() async {
    final resp = await dio.get("/products/low-stock");
    return LowStockResp.fromJson(resp.data);
  }

  Future<List<HighlightUpdateModel>> getUpdateStatus() async {
    final resp = await dio.get("/snapshot/status");
    final List list = resp.data;

    return list.map((e) => HighlightUpdateModel.fromJson(e)).toList();
  }

  Future<List<DeadStockModel>> velocityProduct() async {
    final resp = await dio.get("/transaction/velocity-product");
    final List list = resp.data;
    return list.map((e) => DeadStockModel.fromJson(e)).toList();
  }

  Future<List<NewProdukModel>> getNewProduk() async {
    final resp = await dio.get("/snapshot/newproduct");
    final List list = resp.data;
    return list.map((e) => NewProdukModel.fromJson(e)).toList();
  }

  Future<PromoModel> getPromoModel() async {
    final resp = await dio.get("/products/promo");
    return PromoModel.fromJson(resp.data);
  }

  Future<CapitalModel> getCapitalAlert() async {
    final response = await dio.get(
      '/products/capital-alert',
    );

    return CapitalModel.fromJson(response.data);
  }

  Future<List<ProductPromoResult>> getResultPromo() async {
    final resp = await dio.get(
      '/products/promo-result',
    );
    final List list = resp.data;
    return list.map((e) => ProductPromoResult.fromJson(e)).toList();
  }

  Future<SummaryWeekly> getSummaryModel() async {
    final resp = await dio.get("/summary/weekly");
    return SummaryWeekly.fromJson(resp.data);
  }
}

class AuthApiService {
  static const String baseUrl = "http://127.0.0.1:8000";
  final AuthSessionStorage _session = AuthSessionStorage();

  Future<UserModel?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/register"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
        }),
      );

      if (response.statusCode != 201) {
        print("REGISTER ERROR: ${response.statusCode}");
        print(response.body);
        return null;
      }

      final data = jsonDecode(response.body);

      return UserModel.fromJson(data);
    } catch (e) {
      print("REGISTER EXCEPTION: $e");
      return null;
    }
  }

  // Future<UserModel?> login({
  //   required String email,
  //   required String password,
  // }) async {
  //   throw UnimplementedError();
  // }

  Future<UserModel?> checkSession() async {
    try {
      final token = await _session.getToken();
      print("STORED TOKEN: $token");

      if (token == null || token.isEmpty) {
        return null;
      }

      final response = await http.get(
        Uri.parse("$baseUrl/auth/me"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("SESSION STATUS: ${response.statusCode}");
      print("SESSION RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        await _session.clearToken();
        return null;
      }

      final data = jsonDecode(response.body);

      return UserModel.fromJson(data);
    } catch (e) {
      print("SESSION ERROR: $e");
      return null;
    }
  }

  Future<void> logout() async {
    await _session.clearToken();
  }

  Future<LoginResponse?> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/login"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      print("LOGIN STATUS: ${response.statusCode}");
      print("LOGIN RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      final result = LoginResponse.fromJson(data);
      print("NEW TOKEN: ${result.accessToken}");

      await _session.saveToken(result.accessToken);

      return result;
    } catch (e) {
      print("LOGIN ERROR: $e");
      return null;
    }
  }
}

class BusinessApiService {
  static const String baseUrl = "http://127.0.0.1:8000";

  final AuthSessionStorage _session = AuthSessionStorage();

  Future<bool> setupBusiness({
    required BusinessSetupRequest request,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("BUSINESS SETUP: TOKEN NOT FOUND");
        return false;
      }

      final response = await http.post(
        Uri.parse("$baseUrl/business/setup"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(request.toJson()),
      );

      print("BUSINESS SETUP STATUS: ${response.statusCode}");
      print("BUSINESS SETUP RESPONSE: ${response.body}");

      if (response.statusCode != 201) {
        return false;
      }

      return true;
    } catch (e) {
      print("BUSINESS SETUP ERROR: $e");
      return false;
    }
  }

  Future<BusinessSetupResponse?> getMyBusiness() async {
    try {
      final token = await _session.getToken();

      if (token == null) {
        print("BUSINESS ME: TOKEN NULL");
        return null;
      }

      final response = await http.get(
        Uri.parse("$baseUrl/business/me"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("BUSINESS ME STATUS: ${response.statusCode}");
      print("BUSINESS ME RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return BusinessSetupResponse.fromJson(data);
    } catch (e) {
      print("BUSINESS ME ERROR: $e");
      return null;
    }
  }

  Future<BusinessProfileResponse?> updateProfile({
    required BusinessProfileUpdate payload,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("BUSINESS UPDATE PROFILE: TOKEN NOT FOUND");
        return null;
      }

      final response = await http.post(
        Uri.parse("$baseUrl/business/update-profile"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(payload.toJson()),
      );

      print(
        "BUSINESS UPDATE PROFILE STATUS: ${response.statusCode}",
      );
      print(
        "BUSINESS UPDATE PROFILE RESPONSE: ${response.body}",
      );

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return BusinessProfileResponse.fromJson(data);
    } catch (e) {
      print("BUSINESS UPDATE PROFILE ERROR: $e");
      return null;
    }
  }

  Future<BusinessFinanceResponse?> updateFinance({
    required BusinessFinanceUpdate payload,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("BUSINESS UPDATE FINANCE: TOKEN NOT FOUND");
        return null;
      }

      final response = await http.post(
        Uri.parse("$baseUrl/business/update-finance"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(payload.toJson()),
      );

      print(
        "BUSINESS UPDATE FINANCE STATUS: "
        "${response.statusCode}",
      );

      print(
        "BUSINESS UPDATE FINANCE RESPONSE: "
        "${response.body}",
      );

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return BusinessFinanceResponse.fromJson(data);
    } catch (e) {
      print("BUSINESS UPDATE FINANCE ERROR: $e");
      return null;
    }
  }

  Future<BusinessSettingResponse?> updateSetting({
    required BusinessSettingUpdate payload,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("BUSINESS UPDATE SETTING: TOKEN NOT FOUND");
        return null;
      }

      final response = await http.post(
        Uri.parse("$baseUrl/business/update-setting"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(payload.toJson()),
      );

      print(
        "BUSINESS UPDATE SETTING STATUS: "
        "${response.statusCode}",
      );

      print(
        "BUSINESS UPDATE SETTING RESPONSE: "
        "${response.body}",
      );

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return BusinessSettingResponse.fromJson(data);
    } catch (e) {
      print("BUSINESS UPDATE SETTING ERROR: $e");
      return null;
    }
  }

  Future<List<BusinessExpenseResponse>> getExpenses() async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("BUSINESS EXPENSE GET: TOKEN NOT FOUND");
        return [];
      }

      final response = await http.get(
        Uri.parse("$baseUrl/business/expenses"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("BUSINESS EXPENSE GET STATUS: ${response.statusCode}");
      print("BUSINESS EXPENSE GET RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return [];
      }

      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map(
            (json) => BusinessExpenseResponse.fromJson(json),
          )
          .toList();
    } catch (e) {
      print("BUSINESS EXPENSE GET ERROR: $e");
      return [];
    }
  }

  Future<BusinessExpenseResponse?> createExpense({
    required BusinessExpenseCreate payload,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("BUSINESS EXPENSE CREATE: TOKEN NOT FOUND");
        return null;
      }

      final response = await http.post(
        Uri.parse("$baseUrl/business/expense"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(payload.toJson()),
      );

      print("BUSINESS EXPENSE CREATE STATUS: ${response.statusCode}");
      print("BUSINESS EXPENSE CREATE RESPONSE: ${response.body}");

      if (response.statusCode != 201) {
        return null;
      }

      final data = jsonDecode(response.body);

      return BusinessExpenseResponse.fromJson(data);
    } catch (e) {
      print("BUSINESS EXPENSE CREATE ERROR: $e");
      return null;
    }
  }

  Future<BusinessExpenseResponse?> updateExpense({
    required int expenseId,
    required BusinessExpenseUpdate payload,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("BUSINESS EXPENSE UPDATE: TOKEN NOT FOUND");
        return null;
      }

      final response = await http.put(
        Uri.parse("$baseUrl/business/expense/$expenseId"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(payload.toJson()),
      );

      print("BUSINESS EXPENSE UPDATE STATUS: ${response.statusCode}");
      print("BUSINESS EXPENSE UPDATE RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return BusinessExpenseResponse.fromJson(data);
    } catch (e) {
      print("BUSINESS EXPENSE UPDATE ERROR: $e");
      return null;
    }
  }

  Future<bool> deleteExpense({
    required int expenseId,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("BUSINESS EXPENSE DELETE: TOKEN NOT FOUND");
        return false;
      }

      final response = await http.delete(
        Uri.parse("$baseUrl/business/expense/$expenseId"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("BUSINESS EXPENSE DELETE STATUS: ${response.statusCode}");
      print("BUSINESS EXPENSE DELETE RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return false;
      }

      return true;
    } catch (e) {
      print("BUSINESS EXPENSE DELETE ERROR: $e");
      return false;
    }
  }
}
