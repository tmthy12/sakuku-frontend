import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_response.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_update.dart';
import 'package:sakuku_desktop/pages/controller/business_expense_controller.dart';
import 'package:sakuku_desktop/utils/auto_rupiah.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class EditExpenseDialog extends StatefulWidget {
  final BusinessExpenseResponse expense;

  const EditExpenseDialog({
    super.key,
    required this.expense,
  });

  @override
  State<EditExpenseDialog> createState() => _EditExpenseDialogState();
}

class _EditExpenseDialogState extends State<EditExpenseDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _expenseNameController;
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;

  late String _category;
  late String _expenseType;

  final List<String> _categories = [
    "Operational",
    "Utilities",
    "Internet",
    "Rent",
    "Salary",
    "Other",
  ];

  final List<String> _expenseTypes = [
    "monthly",
    "weekly",
    "yearly",
    "one_time",
  ];

  @override
  void initState() {
    super.initState();

    _expenseNameController = TextEditingController(
      text: widget.expense.expenseName,
    );

    _amountController = TextEditingController(
      text: rupiah(widget.expense.amount),
    );

    _noteController = TextEditingController(
      text: widget.expense.note ?? "",
    );

    _category = _categories.contains(widget.expense.category) ? widget.expense.category : "Other";

    _expenseType = _expenseTypes.contains(widget.expense.expenseType) ? widget.expense.expenseType : "monthly";
  }

  @override
  void dispose() {
    _expenseNameController.dispose();
    _amountController.dispose();
    _noteController.dispose();

    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final amount = parseRupiahD(
      _amountController.text,
    );

    if (amount == null || amount <= 0) {
      return;
    }

    final payload = BusinessExpenseUpdate(
      expenseName: _expenseNameController.text.trim(),
      category: _category,
      amount: amount,
      expenseType: _expenseType,
      note: _noteController.text.trim().isEmpty ? null : _noteController.text.trim(),
    );

    final controller = context.read<BusinessExpenseController>();

    final success = await controller.updateExpense(
      expenseId: widget.expense.id,
      payload: payload,
    );

    if (!mounted) return;

    if (success) {
      Navigator.of(context).pop(true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Expense updated successfully"),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.errorMessage ?? "Failed to update expense",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BusinessExpenseController>();

    return AlertDialog(
      title: const Text(
        "Edit Business Expense",
        style: TextStyle(
          fontWeight: FontWeight.w700,
        ),
      ),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _expenseNameController,
                  enabled: !controller.isSubmitting,
                  decoration: const InputDecoration(
                    labelText: "Expense Name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Expense name is required";
                    }

                    if (value.trim().length < 2) {
                      return "Expense name is too short";
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _category,
                  decoration: const InputDecoration(
                    labelText: "Category",
                    border: OutlineInputBorder(),
                  ),
                  items: _categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: controller.isSubmitting
                      ? null
                      : (value) {
                          if (value == null) return;

                          setState(() {
                            _category = value;
                          });
                        },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _amountController,
                  enabled: !controller.isSubmitting,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    CurrencyInputFormatter(),
                  ],
                  decoration: const InputDecoration(
                    labelText: "Amount",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Amount is required";
                    }

                    final number = parseRupiahD(value);

                    if (number == null) {
                      return "Enter a valid amount";
                    }

                    if (number <= 0) {
                      return "Amount must be greater than 0";
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _expenseType,
                  decoration: const InputDecoration(
                    labelText: "Expense Type",
                    border: OutlineInputBorder(),
                  ),
                  items: _expenseTypes.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(
                        type == "one_time" ? "One Time" : type[0].toUpperCase() + type.substring(1),
                      ),
                    );
                  }).toList(),
                  onChanged: controller.isSubmitting
                      ? null
                      : (value) {
                          if (value == null) return;

                          setState(() {
                            _expenseType = value;
                          });
                        },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _noteController,
                  enabled: !controller.isSubmitting,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "Note",
                    hintText: "Optional note...",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: controller.isSubmitting ? null : () => Navigator.of(context).pop(),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: controller.isSubmitting ? null : _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF147BF7),
            foregroundColor: Colors.white,
          ),
          child: controller.isSubmitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text("Save Changes"),
        ),
      ],
    );
  }
}
