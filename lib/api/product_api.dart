import 'package:sakuku_desktop/api/api_client.dart';
import 'package:sakuku_desktop/models/create_promo_model.dart';
import 'package:sakuku_desktop/models/produk_model.dart';
import 'package:sakuku_desktop/models/restock_model.dart';
import 'package:sakuku_desktop/models/update_meta_model.dart';

class ProductApi {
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

    final resp = await ApiClient.dio.get(
      "/products/get_paginated_product",
      queryParameters: queryParams,
    );

    if (resp.statusCode != 200) {
      throw Exception('Failed to load products');
    }

    return PaginatedProduct.fromJson(resp.data);
  }

  static Future<String?> addProduct({
    required String nama,
    required String jenis,
    required String netto,
    required double hargaBeli,
    required double hargaJual,
    required double marginPersen,
    required int stok,
  }) async {
    final response = await ApiClient.dio.get(
      "/products/",
      data: {
        "Nama_produk": nama,
        "Jenis_produk": jenis,
        "NETTO": netto,
        "Harga_beli": hargaBeli,
        "Harga_jual": hargaJual.isNaN ? null : hargaJual,
        "Margin_persen": marginPersen,
        "Jumlah_produk": stok,
      },
    );

    print("BODY   : ${response.statusCode}");
    print("STATUS : ${response.statusCode}");

    final data = (response.data);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return null; // success
    } else {
      return data["detail"] ?? "Failed to add product";
    }
  }

  Future<bool> restockProduct(String kodeProduk, RestockRequest request) async {
    final response = await ApiClient.dio.put(
      "/products/$kodeProduk/restock",
      data: request.toJson(),
    );

    return response.statusCode == 200;
  }

  Future<bool> updateProduct(String kodeProduk, UpdateMetaModel request) async {
    final response = await ApiClient.dio.put(
      "http://127.0.0.1:8000/products/$kodeProduk/edit",
      data: request.toJson(),
    );

    print("Status: ${response.statusCode}");

    return response.statusCode == 200;
  }

  Future<bool> createPromo({
    required CreatePromoRequest request,
  }) async {
    final response = await ApiClient.dio.post(
      "/products/product-promo",
      data: request.toJson(),
    );

    return response.statusCode == 200;
  }
}
