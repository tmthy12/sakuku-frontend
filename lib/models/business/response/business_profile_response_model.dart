class BusinessProfileUpdate {
  final String? businessName;
  final String? ownerName;
  final String? businessType;
  final String? phone;
  final String? email;
  final String? address;
  final String? businessLogo;
  final String? businessDescription;

  BusinessProfileUpdate({
    this.businessName,
    this.ownerName,
    this.businessType,
    this.phone,
    this.email,
    this.address,
    this.businessLogo,
    this.businessDescription,
  });

  Map<String, dynamic> toJson() {
    return {
      if (businessName != null) "business_name": businessName,
      if (ownerName != null) "owner_name": ownerName,
      if (businessType != null) "business_type": businessType,
      if (phone != null) "phone": phone,
      if (email != null) "email": email,
      if (address != null) "address": address,
      if (businessLogo != null) "business_logo": businessLogo,
      if (businessDescription != null) "business_description": businessDescription,
    };
  }
}
