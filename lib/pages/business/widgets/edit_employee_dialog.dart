import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee_update.dart';
import 'package:sakuku_desktop/pages/controller/employee_controller.dart';
import 'package:sakuku_desktop/utils/auto_rupiah.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class EditEmployeeDialog extends StatefulWidget {
  final EmployeeModel employee;

  const EditEmployeeDialog({
    super.key,
    required this.employee,
  });

  @override
  State<EditEmployeeDialog> createState() => _EditEmployeeDialogState();
}

class _EditEmployeeDialogState extends State<EditEmployeeDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _salaryController;

  late String _role;
  late String _status;

  final List<String> _roles = [
    "cashier",
    "driver",
    "manager",
    "staff",
  ];

  final List<String> _statuses = [
    "active",
    "inactive",
  ];

  @override
  void initState() {
    super.initState();

    final employee = widget.employee;

    _nameController = TextEditingController(
      text: employee.fullName,
    );

    _phoneController = TextEditingController(
      text: employee.phone,
    );

    _emailController = TextEditingController(
      text: employee.email,
    );

    _salaryController = TextEditingController(
      text: rupiah(employee.salary),
    );

    _role = employee.role;
    _status = employee.status;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final salary = parseRupiah(_salaryController.text);

    final payload = EmployeeUpdate(
      fullName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      role: _role,
      salary: salary.toDouble(),
      status: _status,
    );

    final controller = context.read<EmployeeController>();

    final success = await controller.updateEmployee(
      employeeId: widget.employee.id,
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
      title: const Text("Edit Employee"),
      content: SizedBox(
        width: 500,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  enabled: !controller.isSubmitting,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Full name is required";
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  enabled: !controller.isSubmitting,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: "Phone",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Phone is required";
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  enabled: !controller.isSubmitting,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Email is required";
                    }

                    if (!value.contains("@")) {
                      return "Enter a valid email";
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _salaryController,
                  enabled: !controller.isSubmitting,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    CurrencyInputFormatter(),
                  ],
                  decoration: const InputDecoration(
                    labelText: "Salary",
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
                DropdownButtonFormField<String>(
                  value: _status,
                  decoration: const InputDecoration(
                    labelText: "Status",
                    border: OutlineInputBorder(),
                  ),
                  items: _statuses.map((status) {
                    return DropdownMenuItem(
                      value: status,
                      child: Text(
                        status[0].toUpperCase() + status.substring(1),
                      ),
                    );
                  }).toList(),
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
          child: controller.isSubmitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )
              : const Text("Save Changes"),
        ),
      ],
    );
  }
}
