class PayrollUpdate {
  final double? bonus;
  final double? deduction;

  PayrollUpdate({
    this.bonus,
    this.deduction,
  });

  Map<String, dynamic> toJson() {
    return {
      if (bonus != null) 'bonus': bonus,
      if (deduction != null) 'deduction': deduction,
    };
  }
}
