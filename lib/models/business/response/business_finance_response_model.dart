class BusinessFinanceUpdate {
  final double? initialCapital;
  final double? currentCash;
  final double? monthlyProfitTarget;
  final double? emergencyFund;

  BusinessFinanceUpdate({
    this.initialCapital,
    this.currentCash,
    this.monthlyProfitTarget,
    this.emergencyFund,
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
