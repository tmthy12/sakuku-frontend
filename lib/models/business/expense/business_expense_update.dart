class BusinessExpenseUpdate {
  String? expenseName;
  String? category;
  double? amount;
  String? expenseType;
  String? note;

  BusinessExpenseUpdate({
    this.expenseName,
    this.category,
    this.amount,
    this.expenseType,
    this.note,
  });

  Map<String, dynamic> toJson() {
    return {
      if (expenseName != null) "expense_name": expenseName,
      if (category != null) "category": category,
      if (amount != null) "amount": amount,
      if (expenseType != null) "expense_type": expenseType,
      if (note != null) "note": note,
    };
  }
}
