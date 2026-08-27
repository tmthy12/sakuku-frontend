class EmployeeCreate {
  final String fullName;
  final String phone;
  final String? email;
  final String role;
  final double salary;
  final DateTime hireDate;
  final String status;

  EmployeeCreate({
    required this.fullName,
    required this.phone,
    this.email,
    required this.role,
    required this.salary,
    required this.hireDate,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      "full_name": fullName,
      "phone": phone,
      "email": email,
      "role": role,
      "salary": salary,
      "hire_date": hireDate.toIso8601String(),
      "status": status,
    };
  }
}
