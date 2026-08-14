enum UserRole {
  owner,
  manager,
  cashier,
}

class UserModel {
  final int id;
  final String name;
  final String email;
  final UserRole role;
  final int? businessId;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.businessId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      name: json["name"],
      email: json["email"],
      role: UserRole.values.firstWhere(
        (role) => role.name == json["role"],
        orElse: () => UserRole.cashier,
      ),
      businessId: json["business_id"],
    );
  }
}
