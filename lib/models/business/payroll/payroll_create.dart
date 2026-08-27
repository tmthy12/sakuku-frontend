class PayrollCreate {
  final int periodMonth;
  final int periodYear;
  final double bonus;

  PayrollCreate({
    required this.periodMonth,
    required this.periodYear,
    this.bonus = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      "period_month": periodMonth,
      "period_year": periodYear,
      "bonus": bonus,
    };
  }
}
