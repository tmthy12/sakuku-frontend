import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee.dart';
import 'package:sakuku_desktop/pages/business/widgets/add_employee_dialog.dart';
import 'package:sakuku_desktop/pages/business/widgets/edit_employee_dialog.dart';
import 'package:sakuku_desktop/pages/controller/employee_controller.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class BusinessEmployeeSection extends StatefulWidget {
  const BusinessEmployeeSection({super.key});

  @override
  State<BusinessEmployeeSection> createState() => _BusinessEmployeeSectionState();
}

class _BusinessEmployeeSectionState extends State<BusinessEmployeeSection> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EmployeeController>().loadEmployees();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<EmployeeController>(
      builder: (context, controller, child) {
        return _section(
          title: "Employees",
          children: [
            _buildHeader(controller),
            const SizedBox(height: 16),
            if (controller.isLoading) _buildLoadingState() else if (controller.employees.isEmpty) _buildEmptyState() else _buildEmployeeList(controller),
          ],
        );
      },
    );
  }

  Widget _section({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            offset: const Offset(0, 4),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2D2A32),
            ),
          ),
          const SizedBox(height: 4),
          ...children,
        ],
      ),
    );
  }

  Widget _buildHeader(EmployeeController controller) {
    return Row(
      children: [
        Expanded(
          child: Text(
            controller.employees.isEmpty ? "Manage your business employees." : "${controller.employees.length} employee${controller.employees.length == 1 ? '' : 's'} registered.",
            style: const TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
        ),
        const SizedBox(width: 12),
        OutlinedButton.icon(
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) => const AddEmployeeDialog(),
            );
          },
          icon: const Icon(
            Icons.person_add_outlined,
            size: 18,
          ),
          label: const Text("Add Employee"),
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 32,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade200,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            Icons.people_outline,
            size: 42,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          const Text(
            "No employees yet",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Add your first employee to start managing your team.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmployeeList(EmployeeController controller) {
    return Column(
      children: [
        ...controller.employees.map(
          (employee) => _buildEmployeeTile(
            employee,
            controller,
          ),
        ),
      ],
    );
  }

  Widget _buildEmployeeTile(
    EmployeeModel employee,
    EmployeeController controller,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: Colors.grey.shade200,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 5,
          ),
          leading: CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFF147BF7).withOpacity(0.1),
            child: Text(
              employee.fullName.isNotEmpty ? employee.fullName[0].toUpperCase() : "?",
              style: const TextStyle(
                color: Color(0xFF147BF7),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          title: Text(
            employee.fullName,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              "${_formatRole(employee.role)} • ${employee.phone}",
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildStatus(employee.status),
              const SizedBox(width: 14),
              Text(
                rupiah(employee.salary),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
              PopupMenuButton<String>(
                onSelected: (value) async {
                  if (value == "edit") {
                    final updated = await showDialog<bool>(
                      context: context,
                      builder: (_) => EditEmployeeDialog(
                        employee: employee,
                      ),
                    );

                    if (updated == true) {
                      // controller sudah update state
                    }
                  }

                  if (value == "delete") {
                    await _deleteEmployee(employee, controller);
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: "edit",
                    child: Row(
                      children: [
                        Icon(Icons.edit_outlined),
                        SizedBox(width: 10),
                        Text("Edit"),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: "delete",
                    child: Row(
                      children: [
                        Icon(Icons.delete_outline),
                        SizedBox(width: 10),
                        Text("Delete"),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatus(String status) {
    final isActive = status == "active";

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: isActive ? Colors.green.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isActive ? "Active" : "Inactive",
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isActive ? Colors.green.shade700 : Colors.grey.shade700,
        ),
      ),
    );
  }

  String _formatRole(String role) {
    if (role.isEmpty) return "-";

    return role
        .split("_")
        .map(
          (word) => word.isEmpty ? "" : word[0].toUpperCase() + word.substring(1),
        )
        .join(" ");
  }

  Future<void> _deleteEmployee(
    EmployeeModel employee,
    EmployeeController controller,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Employee?"),
          content: Text(
            "Are you sure you want to delete ${employee.fullName}?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) {
      return;
    }

    final success = await controller.deleteEmployee(
      employeeId: employee.id,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "${employee.fullName} deleted successfully.",
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.errorMessage ?? "Failed to delete employee.",
          ),
        ),
      );
    }
  }
}
