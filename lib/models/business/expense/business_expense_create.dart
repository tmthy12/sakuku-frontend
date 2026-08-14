class BusinessExpenseCreate {
  String expenseName;
  String category;
  double amount;
  String expenseType;
  String? note;

  BusinessExpenseCreate({
    this.expenseName = "",
    this.category = "",
    this.amount = 0,
    this.expenseType = "monthly",
    this.note,
  });

  Map<String, dynamic> toJson() {
    return {
      "expense_name": expenseName,
      "category": category,
      "amount": amount,
      "expense_type": expenseType,
      "note": note,
    };
  }
}
