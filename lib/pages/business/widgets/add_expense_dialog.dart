import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:sakuku_desktop/models/business/expense/business_expense_create.dart';
import 'package:sakuku_desktop/pages/controller/business_expense_controller.dart';
import 'package:sakuku_desktop/utils/auto_rupiah.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class AddExpenseDialog extends StatefulWidget {
  const AddExpenseDialog({
    super.key,
  });

  @override
  State<AddExpenseDialog> createState() => _AddExpenseDialogState();
}

class _AddExpenseDialogState extends State<AddExpenseDialog> {
  final _formKey = GlobalKey<FormState>();

  final _expenseNameController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _expenseDate = DateTime.now();

  String _category = "Operational";
  String _expenseType = "monthly";

  @override
  void dispose() {
    _expenseNameController.dispose();
    _amountController.dispose();
    _noteController.dispose();

    super.dispose();
  }

  Future<void> _submit() async {
    print("🔥 SUBMIT START");
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final amount = parseRupiahD(_amountController.text);

    if (amount == null || amount <= 0) {
      return;
    }

    final payload = BusinessExpenseCreate(
      expenseName: _expenseNameController.text.trim(),
      category: _category,
      amount: amount,
      expenseType: _expenseType,
      expenseDate: _expenseDate,
      note: _noteController.text.trim().isEmpty ? null : _noteController.text.trim(),
    );

    final controller = context.read<BusinessExpenseController>();

    final success = await controller.addExpense(
      payload: payload,
    );

    if (!mounted) return;

    if (success) {
      Navigator.of(context).pop(true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Expense added successfully"),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.errorMessage ?? "Failed to add expense",
          ),
        ),
      );
    }
  }

  Future<void> _pickExpenseDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _expenseDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked == null) return;

    setState(() {
      _expenseDate = picked;
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BusinessExpenseController>();

    return AlertDialog(
      title: const Text(
        "Add Business Expense",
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Add a recurring or operational business expense.",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 24),

                // Expense Name
                TextFormField(
                  controller: _expenseNameController,
                  enabled: !controller.isSubmitting,
                  decoration: const InputDecoration(
                    labelText: "Expense Name",
                    hintText: "e.g. Electricity",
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

                // Category
                DropdownButtonFormField<String>(
                  value: _category,
                  decoration: const InputDecoration(
                    labelText: "Category",
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "Operational",
                      child: Text("Operational"),
                    ),
                    DropdownMenuItem(
                      value: "Utilities",
                      child: Text("Utilities"),
                    ),
                    DropdownMenuItem(
                      value: "Internet",
                      child: Text("Internet"),
                    ),
                    DropdownMenuItem(
                      value: "Rent",
                      child: Text("Rent"),
                    ),
                    DropdownMenuItem(
                      value: "Salary",
                      child: Text("Salary"),
                    ),
                    DropdownMenuItem(
                      value: "Other",
                      child: Text("Other"),
                    ),
                  ],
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

                // Amount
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

                InkWell(
                  onTap: controller.isSubmitting ? null : _pickExpenseDate,
                  borderRadius: BorderRadius.circular(4),
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: "Expense Date",
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.calendar_today_outlined),
                    ),
                    child: Text(
                      "${_expenseDate.day.toString().padLeft(2, '0')}/"
                      "${_expenseDate.month.toString().padLeft(2, '0')}/"
                      "${_expenseDate.year}",
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Expense Type
                DropdownButtonFormField<String>(
                  value: _expenseType,
                  decoration: const InputDecoration(
                    labelText: "Expense Type",
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "monthly",
                      child: Text("Monthly"),
                    ),
                    DropdownMenuItem(
                      value: "weekly",
                      child: Text("Weekly"),
                    ),
                    DropdownMenuItem(
                      value: "yearly",
                      child: Text("Yearly"),
                    ),
                    DropdownMenuItem(
                      value: "onetime",
                      child: Text("One Time"),
                    ),
                  ],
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

                // Note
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
          onPressed: controller.isSubmitting
              ? null
              : () {
                  Navigator.of(context).pop();
                },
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
              : const Text("Add Expense"),
        ),
      ],
    );
  }
}
