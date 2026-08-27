class PayrollRulesCreate {
  final bool attendanceDeductionEnabled;
  final String attendanceDeductionType;
  final double attendanceDeductionAmount;
  final int workingDaysPerMonth;

  PayrollRulesCreate({
    required this.attendanceDeductionEnabled,
    required this.attendanceDeductionType,
    required this.attendanceDeductionAmount,
    required this.workingDaysPerMonth,
  });

  Map<String, dynamic> toJson() {
    return {
      "attendance_deduction_enabled": attendanceDeductionEnabled,
      "attendance_deduction_type": attendanceDeductionType,
      "attendance_deduction_amount": attendanceDeductionAmount,
      "working_days_per_month": workingDaysPerMonth,
    };
  }
}
