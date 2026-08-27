import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import 'package:sakuku_desktop/api/api_client.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee_create.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee_update.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_create.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_response.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_update.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_create.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_rules.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_rules_create.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_rules_update.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_update.dart';
import 'package:sakuku_desktop/models/business/setup/business_finance_model.dart';
import 'package:sakuku_desktop/models/business/response/business_finance_response_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_profile_model.dart';
import 'package:sakuku_desktop/models/business/response/business_profile_response_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_setting_model.dart';
import 'package:sakuku_desktop/models/business/response/business_setting_response_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_setup_request.dart';
import 'package:sakuku_desktop/models/business/response/business_setup_response.dart';

import 'package:sakuku_desktop/models/create_promo_model.dart';

import 'package:sakuku_desktop/models/restock_model.dart';

import 'package:sakuku_desktop/models/update_meta_model.dart';
import 'package:sakuku_desktop/pages/auth/models/login_response.dart';
import 'package:sakuku_desktop/pages/auth/models/user_model.dart';
import 'package:sakuku_desktop/services/auth/auth_session_storage.dart';
import '../models/produk_model.dart';

import '../models/insight_produk_model.dart';

final dio = Dio(BaseOptions(
  baseUrl: "http://127.0.0.1:8000",
  connectTimeout: const Duration(seconds: 5),
  receiveTimeout: const Duration(seconds: 5),
));

final String baseUrl = "http://localhost:8000";

// Future<int> fetchTotalProduk() async {
//   final response = await http.get(Uri.parse("$baseUrl/products/produk/total"));

//   if (response.statusCode == 200) {
//     final jsonData = jsonDecode(response.body);
//     return jsonData["total"] ?? 0; //
//   } else {
//     throw Exception("Gagal fetch total produk");
//   }
// }

// Future<PaginatedProduct> getPaginated(
//   int page,
//   int limit, {
//   String search = "",
//   String? category,
//   String? movement,
//   bool lowStock = false,
//   bool isPromo = false,
//   bool isRestock = false,
//   bool isNewProduct = false,
// }) async {
//   final queryParams = {
//     'page': page.toString(),
//     'limit': limit.toString(),
//     'search': search,
//     if (category != null && category.isNotEmpty && category != 'All') 'category': category,
//     if (movement != null && movement.isNotEmpty && movement != 'All') 'movement': movement,
//     if (lowStock) 'low_stock': 'true',
//     if (isPromo) 'is_promo': 'true',
//     if (isRestock) 'is_restock': 'true',
//     if (isNewProduct) 'is_new_produk': 'true',
//   };

//   final uri = Uri.parse('$baseUrl/products/get_paginated_product').replace(
//     queryParameters: queryParams,
//   );

//   final resp = await http.get(uri);

//   if (resp.statusCode != 200) {
//     throw Exception('Failed to load products');
//   }

//   return PaginatedProduct.fromJson(jsonDecode(resp.body));
// }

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
  // static Future<String?> addProduct({
  //   required String nama,
  //   required String jenis,
  //   required String netto,
  //   required double hargaBeli,
  //   required double hargaJual,
  //   required double marginPersen,
  //   required int stok,
  // }) async {
  //   final response = await http.post(Uri.parse("http://127.0.0.1:8000/products/"),
  //       headers: {
  //         "Content-type": "application/json"
  //       },
  //       body: jsonEncode(
  //         {
  //           "Nama_produk": nama,
  //           "Jenis_produk": jenis,
  //           "NETTO": netto,
  //           "Harga_beli": hargaBeli,
  //           "Harga_jual": hargaJual.isNaN ? null : hargaJual,
  //           "Margin_persen": marginPersen,
  //           "Jumlah_produk": stok,
  //         },
  //       ));

  //   print("BODY   : ${response.body}");
  //   print("STATUS : ${response.statusCode}");

  //   final data = jsonDecode(response.body);
  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return null; // success
  //   } else {
  //     return data["detail"] ?? "Failed to add product";
  //   }
  // }
}

// Future<bool> updateProduct(String kodeProduk, UpdateMetaModel request) async {
//   final url = Uri.parse("http://127.0.0.1:8000/products/$kodeProduk/edit");

//   final response = await http.put(
//     url,
//     headers: {
//       "Content-Type": "application/json"
//     },
//     body: jsonEncode(request.toJson()),
//   );

//   print("Status: ${response.statusCode}");
//   print("Response: ${response.body}");

//   return response.statusCode == 200;
// }

// Future<bool> restockProduct(String kodeProduk, RestockRequest request) async {
//   final url = Uri.parse(
//     "http://127.0.0.1:8000/products/$kodeProduk/restock",
//   );

//   final response = await http.put(
//     url,
//     headers: {
//       "Content-Type": "application/json"
//     },
//     body: jsonEncode(request.toJson()),
//   );

//   return response.statusCode == 200;
// }

class ProductInsightService {
  Future<ProductInsightResponse> fetchInsight(int productId) async {
    try {
      final res = await ApiClient.dio.get("/products/insight/$productId");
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

      // print("BUSINESS SETUP STATUS: ${response.statusCode}");
      // print("BUSINESS SETUP RESPONSE: ${response.body}");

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

      // print("BUSINESS ME STATUS: ${response.statusCode}");
      // print("BUSINESS ME RESPONSE: ${response.body}");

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

      // print(
      //   "BUSINESS UPDATE PROFILE STATUS: ${response.statusCode}",
      // );
      // print(
      //   "BUSINESS UPDATE PROFILE RESPONSE: ${response.body}",
      // );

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

      // print(
      //   "BUSINESS UPDATE FINANCE STATUS: "
      //   "${response.statusCode}",
      // );

      // print(
      //   "BUSINESS UPDATE FINANCE RESPONSE: "
      //   "${response.body}",
      // );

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

      // print(
      //   "BUSINESS UPDATE SETTING STATUS: "
      //   "${response.statusCode}",
      // );

      // print(
      //   "BUSINESS UPDATE SETTING RESPONSE: "
      //   "${response.body}",
      // );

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

      // print("BUSINESS EXPENSE GET STATUS: ${response.statusCode}");
      // print("BUSINESS EXPENSE GET RESPONSE: ${response.body}");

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

      // print("BUSINESS EXPENSE CREATE STATUS: ${response.statusCode}");
      // print("BUSINESS EXPENSE CREATE RESPONSE: ${response.body}");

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

      // print("BUSINESS EXPENSE UPDATE STATUS: ${response.statusCode}");
      // print("BUSINESS EXPENSE UPDATE RESPONSE: ${response.body}");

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

      // print("BUSINESS EXPENSE DELETE STATUS: ${response.statusCode}");
      // print("BUSINESS EXPENSE DELETE RESPONSE: ${response.body}");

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

class EmployeeApiService {
  static const String baseUrl = "http://127.0.0.1:8000";

  final AuthSessionStorage _session = AuthSessionStorage();

  Future<List<EmployeeModel>?> getAllEmployees() async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("EMPLOYEE GET TOKEN NULL");
        return null;
      }

      final response = await http.get(
        Uri.parse("$baseUrl/employee/all"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      // print("EMPLOYEE GET STATUS: ${response.statusCode}");
      // print("EMPLOYEE GET RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return null;
      }

      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map(
            (json) => EmployeeModel.fromJson(
              json,
            ),
          )
          .toList();
    } catch (e) {
      print("EMPLOYEE GET ERROR: $e");
      return null;
    }
  }

  Future<EmployeeModel?> getEmployee(int employeeId) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("EMPLOYEE GET ONE TOKEN NULL");
        return null;
      }

      final response = await http.get(
        Uri.parse("$baseUrl/employee/$employeeId"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      // print("EMPLOYEE GET ONE STATUS: ${response.statusCode}");
      // print("EMPLOYEE GET ONE RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return EmployeeModel.fromJson(data);
    } catch (e) {
      print("EMPLOYEE GET ONE ERROR: $e");
      return null;
    }
  }

  Future<EmployeeModel?> createEmployee({
    required EmployeeCreate payload,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("EMPLOYEE CREATE TOKEN NULL");
        return null;
      }

      final response = await http.post(
        Uri.parse("$baseUrl/employee/create"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(payload.toJson()),
      );

      // print("EMPLOYEE CREATE STATUS: ${response.statusCode}");
      // print("EMPLOYEE CREATE RESPONSE: ${response.body}");

      if (response.statusCode != 201) {
        return null;
      }

      final data = jsonDecode(response.body);

      return EmployeeModel.fromJson(data);
    } catch (e) {
      print("EMPLOYEE CREATE ERROR: $e");
      return null;
    }
  }

  Future<EmployeeModel?> updateEmployee({
    required int employeeId,
    required EmployeeUpdate payload,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("EMPLOYEE UPDATE TOKEN NULL");
        return null;
      }

      final response = await http.put(
        Uri.parse("$baseUrl/employee/update/$employeeId"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(payload.toJson()),
      );

      // print("EMPLOYEE UPDATE STATUS: ${response.statusCode}");
      // print("EMPLOYEE UPDATE RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return EmployeeModel.fromJson(data);
    } catch (e) {
      print("EMPLOYEE UPDATE ERROR: $e");
      return null;
    }
  }

  Future<bool> deleteEmployee({
    required int employeeId,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("EMPLOYEE DELETE TOKEN NULL");
        return false;
      }

      final response = await http.delete(
        Uri.parse("$baseUrl/employee/delete/$employeeId"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      // print("EMPLOYEE DELETE STATUS: ${response.statusCode}");
      // print("EMPLOYEE DELETE RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return false;
      }

      return true;
    } catch (e) {
      print("EMPLOYEE DELETE ERROR: $e");
      return false;
    }
  }
}

class PayrollApiService {
  static const String baseUrl = "http://127.0.0.1:8000";

  final AuthSessionStorage _session = AuthSessionStorage();

  Future<List<Payroll>?> getAllPayroll() async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("PAYROLL GET ALL TOKEN NULL");
        return null;
      }

      final response = await http.get(
        Uri.parse("$baseUrl/payroll/all"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      // print("PAYROLL GET ALL STATUS: ${response.statusCode}");
      // print("PAYROLL GET ALL RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return null;
      }

      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map(
            (json) => Payroll.fromJson(json),
          )
          .toList();
    } catch (e) {
      print("PAYROLL GET ALL ERROR: $e");
      return null;
    }
  }

  Future<List<Payroll>?> getEmployeePayroll({
    required int employeeId,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("PAYROLL GET TOKEN NULL");
        return null;
      }

      final response = await http.get(
        Uri.parse("$baseUrl/payroll/employee/$employeeId"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      // print("PAYROLL GET STATUS: ${response.statusCode}");
      // print("PAYROLL GET RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return null;
      }

      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map(
            (json) => Payroll.fromJson(json),
          )
          .toList();
    } catch (e) {
      print("PAYROLL GET ERROR: $e");
      return null;
    }
  }

  Future<Payroll?> createPayroll({
    required int employeeId,
    required PayrollCreate payload,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("PAYROLL CREATE TOKEN NULL");
        return null;
      }

      final response = await http.post(
        Uri.parse("$baseUrl/payroll/create/$employeeId"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(
          payload.toJson(),
        ),
      );

      // print("PAYROLL CREATE STATUS: ${response.statusCode}");
      // print("PAYROLL CREATE RESPONSE: ${response.body}");

      if (response.statusCode == 409) {
        throw Exception(
          "Payroll already exists for this employee and period",
        );
      }

      if (response.statusCode != 201) {
        return null;
      }

      final data = jsonDecode(response.body);

      return Payroll.fromJson(data);
    } catch (e) {
      print("PAYROLL CREATE ERROR: $e");
      rethrow;
    }
  }

  Future<Payroll?> updatePayroll({
    required int payrollId,
    required PayrollUpdate payload,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("PAYROLL UPDATE TOKEN NULL");
        return null;
      }

      final response = await http.put(
        Uri.parse("$baseUrl/payroll/$payrollId"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(
          payload.toJson(),
        ),
      );

      // print("PAYROLL UPDATE STATUS: ${response.statusCode}");
      // print("PAYROLL UPDATE RESPONSE: ${response.body}");

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return Payroll.fromJson(data);
    } catch (e) {
      print("PAYROLL UPDATE ERROR: $e");
      return null;
    }
  }

  Future<bool> deletePayroll({
    required int payrollId,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("PAYROLL DELETE TOKEN NULL");
        return false;
      }

      final response = await http.delete(
        Uri.parse("$baseUrl/payroll/$payrollId"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("PAYROLL DELETE STATUS: ${response.statusCode}");
      print("PAYROLL DELETE RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        return true;
      }

      if (response.statusCode == 409) {
        throw Exception(
          "PAYROLL_CONFLICT:${jsonDecode(response.body)["detail"]}",
        );
      }

      throw Exception(
        "PAYROLL_DELETE_FAILED:${jsonDecode(response.body)["detail"]}",
      );
    } catch (e) {
      print("PAYROLL DELETE ERROR: $e");
      rethrow;
    }
  }

  Future<Payroll?> markAsPaid({
    required int payrollId,
  }) async {
    try {
      final token = await _session.getToken();

      if (token == null || token.isEmpty) {
        print("PAYROLL PAY TOKEN NULL");
        return null;
      }

      final response = await http.post(
        Uri.parse("$baseUrl/payroll/$payrollId/pay"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      // print("PAYROLL PAY STATUS: ${response.statusCode}");
      // print("PAYROLL PAY RESPONSE: ${response.body}");

      if (response.statusCode == 409) {
        throw Exception("PAYROLL_ALREADY_PAID");
      }

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return Payroll.fromJson(data);
    } catch (e) {
      print("PAYROLL PAY ERROR: $e");
      rethrow;
    }
  }
}

class PayrollRulesApiService {
  static const String baseUrl = "http://127.0.0.1:8000";

  final AuthSessionStorage _sesion = AuthSessionStorage();

  Future<PayrollRulesModel?> getPayrollRules() async {
    try {
      final token = await _sesion.getToken();

      if (token == null || token.isEmpty) {
        print("PAYROLL RULES GET TOKEN NULL");
        return null;
      }

      final response = await http.get(
        Uri.parse("$baseUrl/payroll-rules"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      // print(
      //   "PAYROLL RULES GET STATUS: ${response.statusCode}",
      // );
      // print(
      //   "PAYROLL RULES GET RESPONSE: ${response.body}",
      // );

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return PayrollRulesModel.fromJson(data);
    } catch (e) {
      print("PAYROLL RULES GET ERROR: $e");
      return null;
    }
  }

  Future<PayrollRulesModel?> createPayrollRules({
    required PayrollRulesCreate payload,
  }) async {
    try {
      final token = await _sesion.getToken();

      if (token == null || token.isEmpty) {
        print("PAYROLL RULES CREATE TOKEN NULL");
        return null;
      }

      final response = await http.post(
        Uri.parse("$baseUrl/payroll-rules"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(
          payload.toJson(),
        ),
      );

      // print(
      //   "PAYROLL RULES CREATE STATUS: ${response.statusCode}",
      // );
      // print(
      //   "PAYROLL RULES CREATE RESPONSE: ${response.body}",
      // );

      if (response.statusCode != 201) {
        return null;
      }

      final data = jsonDecode(response.body);

      return PayrollRulesModel.fromJson(data);
    } catch (e) {
      print("PAYROLL RULES CREATE ERROR: $e");
      return null;
    }
  }

  Future<PayrollRulesModel?> updatePayrollRules({
    required PayrollRulesUpdate payload,
  }) async {
    try {
      final token = await _sesion.getToken();

      if (token == null || token.isEmpty) {
        print("PAYROLL RULES UPDATE TOKEN NULL");
        return null;
      }

      final response = await http.put(
        Uri.parse("$baseUrl/payroll-rules"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(
          payload.toJson(),
        ),
      );

      // print(
      //   "PAYROLL RULES UPDATE STATUS: ${response.statusCode}",
      // );
      // print(
      //   "PAYROLL RULES UPDATE RESPONSE: ${response.body}",
      // );

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      return PayrollRulesModel.fromJson(data);
    } catch (e) {
      print("PAYROLL RULES UPDATE ERROR: $e");
      return null;
    }
  }
}
