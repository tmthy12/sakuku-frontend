class BusinessExpenseCreate {
  String expenseName;
  String category;
  double amount;
  String expenseType;
  String? note;
  DateTime expenseDate;

  BusinessExpenseCreate({
    this.expenseName = "",
    this.category = "",
    this.amount = 0,
    this.expenseType = "monthly",
    this.note,
    required this.expenseDate,
  });

  Map<String, dynamic> toJson() {
    return {
      "expense_name": expenseName,
      "category": category,
      "amount": amount,
      "expense_type": expenseType,
      "note": note,
      "expense_date": expenseDate.toIso8601String(),
    };
  }
}
