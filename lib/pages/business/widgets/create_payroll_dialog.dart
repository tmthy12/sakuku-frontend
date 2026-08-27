import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_create.dart';
import 'package:sakuku_desktop/pages/controller/payroll_controller.dart';
import 'package:sakuku_desktop/utils/auto_rupiah.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class CreatePayrollDialog extends StatefulWidget {
  final List<EmployeeModel> employees;

  const CreatePayrollDialog({
    super.key,
    required this.employees,
  });

  @override
  State<CreatePayrollDialog> createState() => _CreatePayrollDialogState();
}

class _CreatePayrollDialogState extends State<CreatePayrollDialog> {
  final TextEditingController _bonusController = TextEditingController(text: "Rp 0");

  EmployeeModel? _selectedEmployee;

  late int _selectedMonth;
  late int _selectedYear;

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();

    _selectedMonth = now.month;
    _selectedYear = now.year;

    if (widget.employees.isNotEmpty) {
      _selectedEmployee = widget.employees.first;
    }
  }

  @override
  void dispose() {
    _bonusController.dispose();
    super.dispose();
  }

  double _parseRupiah(String value) {
    return double.tryParse(
          value.replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0;
  }

  String _formatRupiah(num value) {
    return rupiah(value);
  }

  Future<void> _submit() async {
    if (_selectedEmployee == null) {
      _showError("Pilih employee terlebih dahulu.");
      return;
    }

    final payrollController = context.read<PayrollController>();

    final bonus = _parseRupiah(_bonusController.text);

    final payload = PayrollCreate(
      periodMonth: _selectedMonth,
      periodYear: _selectedYear,
      bonus: bonus,
    );

    final result = await payrollController.createPayroll(
      employeeId: _selectedEmployee!.id,
      payload: payload,
    );

    if (!mounted) return;

    if (result) {
      Navigator.pop(context, result);
      return;
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];

    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PayrollController>(
      builder: (context, controller, _) {
        return AlertDialog(
          title: const Text("Create Payroll"),
          content: SizedBox(
            width: 460,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// EMPLOYEE
                  DropdownButtonFormField<EmployeeModel>(
                    value: _selectedEmployee,
                    decoration: const InputDecoration(
                      labelText: "Employee",
                      border: OutlineInputBorder(),
                    ),
                    items: widget.employees.map((employee) {
                      return DropdownMenuItem<EmployeeModel>(
                        value: employee,
                        child: Text(employee.fullName),
                      );
                    }).toList(),
                    onChanged: controller.isSubmitting
                        ? null
                        : (employee) {
                            setState(() {
                              _selectedEmployee = employee;
                            });
                          },
                  ),

                  const SizedBox(height: 16),

                  /// PERIOD
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          value: _selectedMonth,
                          decoration: const InputDecoration(
                            labelText: "Month",
                            border: OutlineInputBorder(),
                          ),
                          items: List.generate(
                            12,
                            (index) {
                              final month = index + 1;

                              return DropdownMenuItem<int>(
                                value: month,
                                child: Text(
                                  _monthName(month),
                                ),
                              );
                            },
                          ),
                          onChanged: controller.isSubmitting
                              ? null
                              : (value) {
                                  if (value == null) return;

                                  setState(() {
                                    _selectedMonth = value;
                                  });
                                },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          value: _selectedYear,
                          decoration: const InputDecoration(
                            labelText: "Year",
                            border: OutlineInputBorder(),
                          ),
                          items: List.generate(
                            5,
                            (index) {
                              final year = DateTime.now().year - 2 + index;

                              return DropdownMenuItem<int>(
                                value: year,
                                child: Text(
                                  year.toString(),
                                ),
                              );
                            },
                          ),
                          onChanged: controller.isSubmitting
                              ? null
                              : (value) {
                                  if (value == null) return;

                                  setState(() {
                                    _selectedYear = value;
                                  });
                                },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// BASIC SALARY
                  TextFormField(
                    initialValue: _selectedEmployee == null
                        ? ""
                        : _formatRupiah(
                            _selectedEmployee!.salary,
                          ),
                    key: ValueKey(
                      _selectedEmployee?.id,
                    ),
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "Basic Salary",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// BONUS
                  TextField(
                    controller: _bonusController,
                    enabled: !controller.isSubmitting,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      CurrencyInputFormatter(),
                    ],
                    decoration: const InputDecoration(
                      labelText: "Bonus",
                      border: OutlineInputBorder(),
                      helperText: "Optional — leave Rp 0 if there is no bonus",
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// INFORMATION
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Payroll calculation",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Attendance deduction and total salary "
                          "will be calculated automatically by the system "
                          "based on Payroll Rules.",
                        ),
                      ],
                    ),
                  ),

                  if (controller.createErrorMessage != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.red.withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.warning_amber_rounded,
                            color: Colors.red,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              controller.createErrorMessage!,
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: controller.isSubmitting
                  ? null
                  : () {
                      Navigator.pop(context);
                    },
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: controller.isSubmitting ? null : _submit,
              child: controller.isSubmitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                  : const Text("Create Payroll"),
            ),
          ],
        );
      },
    );
  }
}
