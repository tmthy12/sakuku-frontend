class ProductPromoResult {
  final String promoName;
  final String productName;
  final DateTime startDt;
  final DateTime endDt;
  final num promoLift;
  final int finalQty;
  final int? targetQty;
  final String status;
  final String summary;
  final String recommend;
  final num pacRatio;
  ProductPromoResult({
    required this.productName,
    required this.promoName,
    required this.startDt,
    required this.endDt,
    required this.finalQty,
    required this.promoLift,
    required this.pacRatio,
    required this.recommend,
    required this.status,
    required this.summary,
    this.targetQty,
  });

  factory ProductPromoResult.fromJson(Map<String, dynamic> json) {
    return ProductPromoResult(
      promoName: json['promo_name'],
      productName: json['product_name'],
      startDt: DateTime.parse(json['start_date']),
      endDt: DateTime.parse(json['end_date']),
      promoLift: json['promo_lift'],
      status: json['status'],
      summary: json['summary'],
      recommend: json['recommendation'],
      pacRatio: json['pace_ratio'],
      targetQty: json['target_qty'],
      finalQty: json['final_qty'],
    );
  }
}
