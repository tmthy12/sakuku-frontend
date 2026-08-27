class EmployeeUpdate {
  final String? fullName;
  final String? phone;
  final String? email;
  final String? role;
  final double? salary;
  final DateTime? hireDate;
  final String? status;

  EmployeeUpdate({
    this.fullName,
    this.phone,
    this.email,
    this.role,
    this.salary,
    this.hireDate,
    this.status,
  });

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};

    if (fullName != null) {
      data["full_name"] = fullName;
    }

    if (phone != null) {
      data["phone"] = phone;
    }

    if (email != null) {
      data["email"] = email;
    }

    if (role != null) {
      data["role"] = role;
    }

    if (salary != null) {
      data["salary"] = salary;
    }

    if (hireDate != null) {
      data["hire_date"] = hireDate!.toIso8601String();
    }

    if (status != null) {
      data["status"] = status;
    }

    return data;
  }
}
