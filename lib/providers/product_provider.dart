import 'dart:async';
import 'package:sakuku_desktop/api/product_api.dart';
import 'package:sakuku_desktop/models/create_promo_model.dart';
import 'package:sakuku_desktop/models/restock_model.dart';
import 'package:sakuku_desktop/models/update_meta_model.dart';
import 'package:flutter/material.dart';
import '../models/produk_model.dart';
import '../api/pipe_api.dart';

class ProductProvider with ChangeNotifier {
  final ProductAPI service = ProductAPI();
  final ProductApi _service = ProductApi();

  Timer? _debounce;
  List<ProdukModel> allProducts = [];
  List<ProdukModel> products = [];

  int page = 1;
  int limit = 50;
  int totalProduk = 0;
  int grandTotal = 0;

  bool isLoading = false;
  bool hasMore = true;
  bool isLowStockMode = false;
  bool isPromoMode = false;
  bool isRestockMode = false;
  bool isNewProductMode = false;
  String search = "";
  String? selectedCategory;
  String? movementCategory;
  String? error;

  Future<void> loadInitial() async {
    page = 1;

    hasMore = true;
    products = [];
    isLoading = true;

    final resp = await _service.getPaginated(
      page,
      limit,
      search: search,
      category: selectedCategory,
      movement: movementCategory,
      lowStock: isLowStockMode,
      isPromo: isPromoMode,
      isRestock: isRestockMode,
      isNewProduct: isNewProductMode,
    );

    products = resp.data;
    hasMore = resp.hasMore;
    totalProduk = resp.totalItems;

    page++;

    isLoading = false;
    notifyListeners();
  }

  Future<void> loadNextPage() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    notifyListeners();

    final resp = await _service.getPaginated(
      page,
      limit,
      search: search,
      category: selectedCategory,
      movement: movementCategory,
      lowStock: isLowStockMode,
      isPromo: isPromoMode,
      isRestock: isRestockMode,
      isNewProduct: isNewProductMode,
    );

    products.addAll(resp.data);
    hasMore = resp.hasMore;

    page++;

    isLoading = false;
    notifyListeners();
  }

  void updateSearch(String value) {
    search = value;
    _debounce?.cancel();
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 300), () {
      loadInitial(); // reload data
    });
    // notifyListeners();
  }

  // void toggleLowStockFilter() {
  //   isLowStockMode = !isLowStockMode;
  //   loadInitial();
  // }

  // void toggleIsPromoFilter() {
  //   isPromoMode = !isPromoMode;
  //   loadInitial();
  // }

  Future<void> applyFilter({
    String? category,
    String? movement,
    bool? lowStock,
    bool? isPromo,
    bool? isRestock,
    bool? isNewProduct,
  }) async {
    selectedCategory = category;
    movementCategory = movement;

    if (lowStock != null) {
      isLowStockMode = lowStock;
    }

    if (isPromo != null) {
      isPromoMode = isPromo;
    }

    if (isRestock != null) {
      isRestockMode = isRestock;
    }

    if (isNewProduct != null) {
      isNewProductMode = isNewProduct;
    }

    await loadInitial();
  }

  Future<bool> restock({
    required String kodeProduk,
    required RestockRequest request,
  }) async {
    final success = await _service.restockProduct(kodeProduk, request);

    if (success) {
      await loadInitial();
    }

    return success;
  }

  Future<bool> updateMeta({
    required String kodeProduk,
    required UpdateMetaModel request,
  }) async {
    final succes = await _service.updateProduct(kodeProduk, request);
    if (succes) {
      await loadInitial();
    }
    return succes;
  }

  Future<bool> createPromo({
    required CreatePromoRequest request,
  }) async {
    return await _service.createPromo(
      request: request,
    );
  }

  String get summaryLabel {
    if (isPromoMode) {
      return "Promo Product";
    }
    if (isLowStockMode) {
      return "Low Stock Products";
    }
    if (selectedCategory != null && selectedCategory != "All") {
      return "Total Products $selectedCategory";
    }
    if (search.isNotEmpty) {
      return "Search results";
    }
    if (isRestockMode) {
      return "latest Restock";
    }
    if (isNewProductMode) {
      return "New Product";
    }

    return "Active Products";
  }
}
