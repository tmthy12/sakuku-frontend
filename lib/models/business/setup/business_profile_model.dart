class BusinessProfileModel {
  String businessName;
  String ownerName;
  String businessType;
  String phone;
  String email;
  String address;
  String? businessLogo;
  String? businessDescription;

  BusinessProfileModel({
    this.businessName = "",
    this.ownerName = "",
    this.businessType = "Retail Store",
    this.phone = "",
    this.email = "",
    this.address = "",
    this.businessLogo,
    this.businessDescription,
  });

  Map<String, dynamic> toJson() {
    return {
      "business_name": businessName,
      "owner_name": ownerName,
      "business_type": businessType,
      "phone": phone,
      "email": email,
      "address": address,
      "business_logo": businessLogo,
      "business_description": businessDescription,
    };
  }
}

class BusinessProfileResponse {
  final int id;
  final String businessName;
  final String ownerName;
  final String businessType;
  final String phone;
  final String email;
  final String address;
  final String? businessLogo;
  final String? businessDescription;
  final DateTime createdAt;
  final DateTime updatedAt;

  BusinessProfileResponse({
    required this.id,
    required this.businessName,
    required this.ownerName,
    required this.businessType,
    required this.phone,
    required this.email,
    required this.address,
    this.businessLogo,
    this.businessDescription,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BusinessProfileResponse.fromJson(Map<String, dynamic> json) {
    return BusinessProfileResponse(
      id: json["id"],
      businessName: json["business_name"] ?? "",
      ownerName: json["owner_name"] ?? "",
      businessType: json["business_type"] ?? "",
      phone: json["phone"] ?? "",
      email: json["email"] ?? "",
      address: json["address"] ?? "",
      businessLogo: json["business_logo"],
      businessDescription: json["business_description"],
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
    );
  }
}
