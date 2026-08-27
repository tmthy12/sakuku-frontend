import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_rules.dart';
import 'package:sakuku_desktop/pages/controller/payroll_rules_controller.dart';
import 'package:sakuku_desktop/utils/auto_rupiah.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class PayrollRulesDialog extends StatefulWidget {
  final PayrollRulesModel? rules;

  const PayrollRulesDialog({
    super.key,
    this.rules,
  });

  @override
  State<PayrollRulesDialog> createState() => _PayrollRulesDialogState();
}

class _PayrollRulesDialogState extends State<PayrollRulesDialog> {
  late bool _attendanceEnabled;
  late String _deductionType;

  final TextEditingController _amountController = TextEditingController();

  final TextEditingController _workingDaysController = TextEditingController();

  bool get isEdit => widget.rules != null;

  @override
  void initState() {
    super.initState();

    final rules = widget.rules;

    _attendanceEnabled = rules?.attendanceDeductionEnabled ?? true;

    _deductionType = rules?.attendanceDeductionType ?? "fixed";

    _amountController.text = widget.rules != null ? rupiah(widget.rules!.attendanceDeductionAmount) : "";

    _workingDaysController.text = rules?.workingDaysPerMonth.toString() ?? "26";
  }

  @override
  void dispose() {
    _amountController.dispose();
    _workingDaysController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final controller = context.read<PayrollRulesController>();

    final amount = double.tryParse(_amountController.text.trim());

    final workingDays = int.tryParse(_workingDaysController.text.trim());

    if (amount == null || amount < 0) {
      _showError("Invalid deduction amount.");
      return;
    }

    if (workingDays == null || workingDays <= 0) {
      _showError("Invalid working days.");
      return;
    }

    bool success;

    if (isEdit) {
      success = await controller.updateRules(
        rulesId: widget.rules!.id,
        attendanceDeductionEnabled: _attendanceEnabled,
        attendanceDeductionType: _deductionType,
        attendanceDeductionAmount: amount,
        workingDaysPerMonth: workingDays,
      );
    } else {
      success = await controller.createRules(
        attendanceDeductionEnabled: _attendanceEnabled,
        attendanceDeductionType: _deductionType,
        attendanceDeductionAmount: amount,
        workingDaysPerMonth: workingDays,
      );
    }

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
    } else {
      _showError(
        controller.error ?? "Failed to save payroll rules.",
      );
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        isEdit ? "Edit Payroll Rules" : "Set Payroll Rules",
      ),
      content: SizedBox(
        width: 460,
        child: Consumer<PayrollRulesController>(
          builder: (context, controller, _) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    "Attendance Deduction",
                  ),
                  subtitle: const Text(
                    "Deduct salary based on employee attendance.",
                  ),
                  value: _attendanceEnabled,
                  onChanged: controller.isSaving
                      ? null
                      : (value) {
                          setState(() {
                            _attendanceEnabled = value;
                          });
                        },
                ),
                if (_attendanceEnabled) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _deductionType,
                    decoration: const InputDecoration(
                      labelText: "Deduction Type",
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: "fixed",
                        child: Text("Fixed Amount"),
                      ),
                      DropdownMenuItem(
                        value: "daily",
                        child: Text("Daily Salary"),
                      ),
                      DropdownMenuItem(
                        value: "percentage",
                        child: Text("Percentage"),
                      ),
                    ],
                    onChanged: controller.isSaving
                        ? null
                        : (value) {
                            if (value == null) return;

                            setState(() {
                              _deductionType = value;
                            });
                          },
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _amountController,
                    enabled: !controller.isSaving,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      CurrencyInputFormatter(),
                    ],
                    decoration: const InputDecoration(
                      labelText: "Deduction Amount",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                TextField(
                  controller: _workingDaysController,
                  enabled: !controller.isSaving,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Working Days / Month",
                    suffixText: "days",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            if (!context.read<PayrollRulesController>().isSaving) {
              Navigator.pop(context);
            }
          },
          child: const Text("Cancel"),
        ),
        Consumer<PayrollRulesController>(
          builder: (context, controller, _) {
            return ElevatedButton(
              onPressed: controller.isSaving ? null : _save,
              child: controller.isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      isEdit ? "Save Changes" : "Save Rules",
                    ),
            );
          },
        ),
      ],
    );
  }
}
