class BusinessFinanceModel {
  double initialCapital;
  double currentCash;
  double monthlyProfitTarget;
  double emergencyFund;

  BusinessFinanceModel({
    this.initialCapital = 0,
    this.currentCash = 0,
    this.monthlyProfitTarget = 0,
    this.emergencyFund = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      "initial_capital": initialCapital,
      "current_cash": currentCash,
      "monthly_profit_target": monthlyProfitTarget,
      "emergency_fund": emergencyFund,
    };
  }
}

class BusinessFinanceResponse {
  final int id;
  final int businessId;
  final double initialCapital;
  final double currentCash;
  final double monthlyProfitTarget;
  final double emergencyFund;
  final DateTime createdAt;
  final DateTime updatedAt;

  BusinessFinanceResponse({
    required this.id,
    required this.businessId,
    required this.initialCapital,
    required this.currentCash,
    required this.monthlyProfitTarget,
    required this.emergencyFund,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BusinessFinanceResponse.fromJson(Map<String, dynamic> json) {
    return BusinessFinanceResponse(
      id: json["id"],
      businessId: json["business_id"],
      initialCapital: (json["initial_capital"] ?? 0).toDouble(),
      currentCash: (json["current_cash"] ?? 0).toDouble(),
      monthlyProfitTarget: (json["monthly_profit_target"] ?? 0).toDouble(),
      emergencyFund: (json["emergency_fund"] ?? 0).toDouble(),
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
    );
  }
}
