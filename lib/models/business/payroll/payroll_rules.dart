class PayrollRulesModel {
  final int id;
  final int businessId;
  final bool attendanceDeductionEnabled;
  final String attendanceDeductionType;
  final double attendanceDeductionAmount;
  final int workingDaysPerMonth;

  PayrollRulesModel({
    required this.id,
    required this.businessId,
    required this.attendanceDeductionEnabled,
    required this.attendanceDeductionType,
    required this.attendanceDeductionAmount,
    required this.workingDaysPerMonth,
  });

  factory PayrollRulesModel.fromJson(Map<String, dynamic> json) {
    return PayrollRulesModel(
      id: json["id"],
      businessId: json["business_id"],
      attendanceDeductionEnabled: json["attendance_deduction_enabled"] ?? false,
      attendanceDeductionType: json["attendance_deduction_type"] ?? "fixed",
      attendanceDeductionAmount: (json["attendance_deduction_amount"] ?? 0).toDouble(),
      workingDaysPerMonth: json["working_days_per_month"] ?? 26,
    );
  }
}
