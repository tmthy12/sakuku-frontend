class PromoModel {
  final int activeCount;
  final int scheduledCount;

  final List<PromoItem> activePromos;
  final List<PromoItem> scheduledPromos;

  PromoModel({
    required this.activeCount,
    required this.scheduledCount,
    required this.activePromos,
    required this.scheduledPromos,
  });

  factory PromoModel.fromJson(Map<String, dynamic> json) {
    return PromoModel(
      activeCount: json['active_count'] ?? 0,
      scheduledCount: json['scheduled_count'] ?? 0,
      activePromos: (json['active_promos'] as List<dynamic>?)
              ?.map(
                (e) => PromoItem.fromJson(e),
              )
              .toList() ??
          [],
      scheduledPromos: (json['scheduled_promos'] as List<dynamic>?)
              ?.map(
                (e) => PromoItem.fromJson(e),
              )
              .toList() ??
          [],
    );
  }
}

class PromoItem {
  final String promoLabel;
  final String namaProduk;

  final num originalPrice;
  final num promoPrice;

  final String? notes;

  final DateTime startDate;
  final DateTime endDate;

  final num daysRemaining;

  PromoItem({
    required this.promoLabel,
    required this.namaProduk,
    required this.originalPrice,
    required this.promoPrice,
    required this.notes,
    required this.startDate,
    required this.endDate,
    required this.daysRemaining,
  });

  factory PromoItem.fromJson(
    Map<String, dynamic> json,
  ) {
    return PromoItem(
      promoLabel: json['promo_name'] ?? '',
      namaProduk: json['product_name'] ?? '',
      originalPrice: json['original_price'] ?? 0,
      promoPrice: json['promo_price'] ?? 0,
      notes: json['notes'],
      startDate: DateTime.parse(
        json['start_date'],
      ),
      endDate: DateTime.parse(
        json['end_date'],
      ),
      daysRemaining: json['days_remaining'] ?? 0,
    );
  }
}
