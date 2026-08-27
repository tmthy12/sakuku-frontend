class Payroll {
  final int id;
  final int employeeId;
  final String employeeName;

  final int periodMonth;
  final int periodYear;

  final double basicSalary;
  final double bonus;
  final double deduction;
  final double totalSalary;

  final DateTime? paymentDate;
  final String paymentStatus;

  final DateTime createdAt;

  Payroll({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.periodMonth,
    required this.periodYear,
    required this.basicSalary,
    required this.bonus,
    required this.deduction,
    required this.totalSalary,
    this.paymentDate,
    required this.paymentStatus,
    required this.createdAt,
  });

  factory Payroll.fromJson(Map<String, dynamic> json) {
    return Payroll(
      id: json["id"],
      employeeId: json["employee_id"],
      employeeName: json["employee_name"],
      periodMonth: json["period_month"],
      periodYear: json["period_year"],
      basicSalary: (json["basic_salary"] as num).toDouble(),
      bonus: (json["bonus"] as num).toDouble(),
      deduction: (json["deduction"] as num).toDouble(),
      totalSalary: (json["total_salary"] as num).toDouble(),
      paymentDate: json["payment_date"] != null ? DateTime.parse(json["payment_date"]) : null,
      paymentStatus: json["payment_status"],
      createdAt: DateTime.parse(json["created_at"]),
    );
  }
}
