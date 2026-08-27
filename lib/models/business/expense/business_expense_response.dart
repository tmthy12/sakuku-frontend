class BusinessExpenseResponse {
  final int id;
  final int businessId;

  final String expenseName;
  final String category;
  final double amount;
  final String expenseType;
  final String? note;

  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime expenseDate;

  BusinessExpenseResponse({
    required this.id,
    required this.businessId,
    required this.expenseName,
    required this.category,
    required this.amount,
    required this.expenseType,
    required this.expenseDate,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BusinessExpenseResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return BusinessExpenseResponse(
      id: json["id"],
      businessId: json["business_id"],
      expenseName: json["expense_name"] ?? "",
      category: json["category"] ?? "",
      amount: (json["amount"] as num?)?.toDouble() ?? 0,
      expenseType: json["expense_type"] ?? "",
      expenseDate: DateTime.parse(json["expense_date"]),
      note: json["note"],
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
    );
  }
}
