import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee_create.dart';
import 'package:sakuku_desktop/pages/controller/employee_controller.dart';
import 'package:sakuku_desktop/utils/auto_rupiah.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class AddEmployeeDialog extends StatefulWidget {
  const AddEmployeeDialog({super.key});

  @override
  State<AddEmployeeDialog> createState() => _AddEmployeeDialogState();
}

class _AddEmployeeDialogState extends State<AddEmployeeDialog> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _salaryController = TextEditingController();

  String _role = "cashier";
  DateTime _hireDate = DateTime.now();
  String _status = "active";

  final List<String> _roles = [
    "cashier",
    "manager",
    "staff",
    "admin",
    "driver"
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  Future<void> _pickHireDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _hireDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked == null) return;

    setState(() {
      _hireDate = picked;
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final salary = parseRupiah(_salaryController.text);

    if (salary <= 0) {
      return;
    }

    final payload = EmployeeCreate(
      fullName: _fullNameController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
      role: _role,
      salary: salary.toDouble(),
      hireDate: _hireDate,
      status: _status,
    );

    final controller = context.read<EmployeeController>();

    final success = await controller.addEmployee(
      payload: payload,
    );

    if (!mounted) return;

    if (success) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<EmployeeController>();

    return AlertDialog(
      title: const Text("Add Employee"),
      content: SizedBox(
        width: 500,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // FULL NAME
                TextFormField(
                  controller: _fullNameController,
                  enabled: !controller.isSubmitting,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    hintText: "Enter employee name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Full name is required";
                    }

                    if (value.trim().length < 3) {
                      return "Name must be at least 3 characters";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // PHONE
                TextFormField(
                  controller: _phoneController,
                  enabled: !controller.isSubmitting,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: "Phone",
                    hintText: "08xxxxxxxxxx",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Phone is required";
                    }

                    final phone = value.trim();

                    if (!RegExp(r'^[0-9+\-\s]+$').hasMatch(phone)) {
                      return "Enter a valid phone number";
                    }

                    if (phone.replaceAll(RegExp(r'[^0-9]'), '').length < 10) {
                      return "Phone number is too short";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // EMAIL
                TextFormField(
                  controller: _emailController,
                  enabled: !controller.isSubmitting,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    hintText: "employee@email.com",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return null;
                    }

                    final email = value.trim();

                    if (!RegExp(
                      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                    ).hasMatch(email)) {
                      return "Enter a valid email";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // ROLE
                DropdownButtonFormField<String>(
                  value: _role,
                  decoration: const InputDecoration(
                    labelText: "Role",
                    border: OutlineInputBorder(),
                  ),
                  items: _roles.map((role) {
                    return DropdownMenuItem(
                      value: role,
                      child: Text(
                        role[0].toUpperCase() + role.substring(1),
                      ),
                    );
                  }).toList(),
                  onChanged: controller.isSubmitting
                      ? null
                      : (value) {
                          if (value == null) return;

                          setState(() {
                            _role = value;
                          });
                        },
                ),

                const SizedBox(height: 16),

                // SALARY
                TextFormField(
                  controller: _salaryController,
                  enabled: !controller.isSubmitting,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    CurrencyInputFormatter(),
                  ],
                  decoration: const InputDecoration(
                    labelText: "Salary",
                    hintText: "Rp 0",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Salary is required";
                    }

                    final salary = parseRupiah(value);

                    if (salary <= 0) {
                      return "Salary must be greater than 0";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // HIRE DATE
                InkWell(
                  onTap: controller.isSubmitting ? null : _pickHireDate,
                  borderRadius: BorderRadius.circular(8),
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: "Hire Date",
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.calendar_today_outlined),
                    ),
                    child: Text(
                      "${_hireDate.day.toString().padLeft(2, '0')}/"
                      "${_hireDate.month.toString().padLeft(2, '0')}/"
                      "${_hireDate.year}",
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // STATUS
                DropdownButtonFormField<String>(
                  value: _status,
                  decoration: const InputDecoration(
                    labelText: "Status",
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "active",
                      child: Text("Active"),
                    ),
                    DropdownMenuItem(
                      value: "inactive",
                      child: Text("Inactive"),
                    ),
                  ],
                  onChanged: controller.isSubmitting
                      ? null
                      : (value) {
                          if (value == null) return;

                          setState(() {
                            _status = value;
                          });
                        },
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
              : const Text("Add Employee"),
        ),
      ],
    );
  }
}
