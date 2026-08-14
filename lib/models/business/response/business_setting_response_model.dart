class BusinessSettingUpdate {
  final String? currency;
  final String? timezone;
  final String? language;
  final String? theme;
  final String? dateFormat;
  final int? lowStockThreshold;
  final bool? taxEnabled;
  final double? taxPercentage;
  final String? receiptFooter;

  BusinessSettingUpdate({
    this.currency,
    this.timezone,
    this.language,
    this.theme,
    this.dateFormat,
    this.lowStockThreshold,
    this.taxEnabled,
    this.taxPercentage,
    this.receiptFooter,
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
