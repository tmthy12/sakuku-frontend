class PayrollRulesUpdate {
  final bool? attendanceDeductionEnabled;
  final String? attendanceDeductionType;
  final double? attendanceDeductionAmount;
  final int? workingDaysPerMonth;

  PayrollRulesUpdate({
    this.attendanceDeductionEnabled,
    this.attendanceDeductionType,
    this.attendanceDeductionAmount,
    this.workingDaysPerMonth,
  });

  Map<String, dynamic> toJson() {
    return {
      if (attendanceDeductionEnabled != null) "attendance_deduction_enabled": attendanceDeductionEnabled,
      if (attendanceDeductionType != null) "attendance_deduction_type": attendanceDeductionType,
      if (attendanceDeductionAmount != null) "attendance_deduction_amount": attendanceDeductionAmount,
      if (workingDaysPerMonth != null) "working_days_per_month": workingDaysPerMonth,
    };
  }
}
