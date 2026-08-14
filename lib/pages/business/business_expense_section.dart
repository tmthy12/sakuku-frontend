import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_response.dart';
import 'package:sakuku_desktop/pages/business/widgets/add_expense_dialog.dart';
import 'package:sakuku_desktop/pages/business/widgets/edit_expense_dialog.dart';
import 'package:sakuku_desktop/pages/controller/business_expense_controller.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class BusinessExpenseSection extends StatefulWidget {
  const BusinessExpenseSection({
    super.key,
  });

  @override
  State<BusinessExpenseSection> createState() => _BusinessExpenseSectionState();
}

class _BusinessExpenseSectionState extends State<BusinessExpenseSection> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BusinessExpenseController>().loadExpenses();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BusinessExpenseController>();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(controller),
          const SizedBox(height: 24),
          if (controller.isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: CircularProgressIndicator(),
              ),
            )
          else if (controller.expenses.isEmpty)
            _buildEmptyState()
          else
            _buildExpenseList(controller.expenses),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BusinessExpenseController controller,
  ) {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFFEAF3FF),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.receipt_long_outlined,
            color: Color(0xFF147BF7),
            size: 27,
          ),
        ),
        const SizedBox(width: 16),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Business Expenses",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Manage your recurring business expenses.",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
        ElevatedButton.icon(
          onPressed: controller.isSubmitting
              ? null
              : () async {
                  await showDialog(
                    context: context,
                    builder: (_) => const AddExpenseDialog(),
                  );
                },
          icon: const Icon(Icons.add),
          label: const Text("Add Expense"),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF147BF7),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 14,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExpenseList(
    List<BusinessExpenseResponse> expenses,
  ) {
    return Column(
      children: expenses.map((expense) {
        return _buildExpenseItem(expense);
      }).toList(),
    );
  }

  Widget _buildExpenseItem(
    BusinessExpenseResponse expense,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF3FF),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.payments_outlined,
              color: Color(0xFF147BF7),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense.expenseName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${expense.category} • ${expense.expenseType}",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Text(
            rupiah(expense.amount),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF147BF7),
            ),
          ),
          const SizedBox(width: 14),
          IconButton(
            onPressed: () async {
              await showDialog(
                context: context,
                builder: (_) => EditExpenseDialog(
                  expense: expense,
                ),
              );
            },
            icon: const Icon(
              Icons.edit_outlined,
              size: 20,
            ),
            tooltip: "Edit",
          ),
          IconButton(
            onPressed: () {
              _confirmDelete(
                context,
                expense,
              );
            },
            icon: const Icon(
              Icons.delete_outline,
              size: 20,
            ),
            tooltip: "Delete",
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 35,
      ),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 42,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          Text(
            "No expenses configured",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Add your business expenses to keep your financial data accurate.",
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    BusinessExpenseResponse expense,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            "Delete Expense?",
            style: TextStyle(
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            'Are you sure you want to delete "${expense.expenseName}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) {
      return;
    }

    final controller = context.read<BusinessExpenseController>();

    final success = await controller.deleteExpense(
      expenseId: expense.id,
    );

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '"${expense.expenseName}" deleted successfully',
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.errorMessage ?? "Failed to delete expense",
          ),
        ),
      );
    }
  }
}
