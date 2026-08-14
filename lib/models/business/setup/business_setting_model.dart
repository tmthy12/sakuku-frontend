class BusinessSettingModel {
  String currency;
  String timezone;
  String language;
  String theme;
  String dateFormat;

  int lowStockThreshold;

  bool taxEnabled;

  double taxPercentage;

  String receiptFooter;

  BusinessSettingModel({
    this.currency = "IDR",
    this.timezone = "Asia/Jakarta",
    this.language = "id",
    this.theme = "light",
    this.dateFormat = "dd/MM/yyyy",
    this.lowStockThreshold = 10,
    this.taxEnabled = false,
    this.taxPercentage = 11,
    this.receiptFooter = "",
  });

  Map<String, dynamic> toJson() {
    return {
      "currency": currency,
      "timezone": timezone,
      "language": language,
      "theme": theme,
      "date_format": dateFormat,
      "low_stock_threshold": lowStockThreshold,
      "tax_enabled": taxEnabled,
      "tax_percentage": taxPercentage,
      "receipt_footer": receiptFooter,
    };
  }
}

class BusinessSettingResponse {
  final int id;
  final int businessId;
  final String currency;
  final String timezone;
  final String language;
  final String theme;
  final String dateFormat;
  final int lowStockThreshold;
  final bool taxEnabled;
  final double taxPercentage;
  final String? receiptFooter;
  final DateTime createdAt;
  final DateTime updatedAt;

  BusinessSettingResponse({
    required this.id,
    required this.businessId,
    required this.currency,
    required this.timezone,
    required this.language,
    required this.theme,
    required this.dateFormat,
    required this.lowStockThreshold,
    required this.taxEnabled,
    required this.taxPercentage,
    this.receiptFooter,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BusinessSettingResponse.fromJson(Map<String, dynamic> json) {
    return BusinessSettingResponse(
      id: json["id"],
      businessId: json["business_id"],
      currency: json["currency"] ?? "IDR",
      timezone: json["timezone"] ?? "Asia/Jakarta",
      language: json["language"] ?? "id",
      theme: json["theme"] ?? "light",
      dateFormat: json["date_format"] ?? "dd/MM/yyyy",
      lowStockThreshold: json["low_stock_threshold"] ?? 10,
      taxEnabled: json["tax_enabled"] ?? false,
      taxPercentage: (json["tax_percentage"] ?? 0).toDouble(),
      receiptFooter: json["receipt_footer"],
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
    );
  }
}
