class EmployeeModel {
  final int id;
  final int businessId;

  final String fullName;
  final String phone;
  final String email;
  final String role;

  final double salary;
  final DateTime hireDate;
  final String status;

  final DateTime createdAt;
  final DateTime updatedAt;

  EmployeeModel({
    required this.id,
    required this.businessId,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.role,
    required this.salary,
    required this.hireDate,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    return EmployeeModel(
      id: json["id"],
      businessId: json["business_id"],
      fullName: json["full_name"] ?? "",
      phone: json["phone"] ?? "",
      email: json["email"] ?? "",
      role: json["role"] ?? "",
      salary: (json["salary"] ?? 0).toDouble(),
      hireDate: DateTime.parse(json["hire_date"]),
      status: json["status"] ?? "",
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
    );
  }
}
