import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll.dart';
import 'package:sakuku_desktop/pages/business/widgets/create_payroll_dialog.dart';
import 'package:sakuku_desktop/pages/business/widgets/payroll_dialog.dart';
import 'package:sakuku_desktop/pages/controller/employee_controller.dart';
import 'package:sakuku_desktop/pages/controller/payroll_controller.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class BusinessPayrollSection extends StatefulWidget {
  const BusinessPayrollSection({super.key});

  @override
  State<BusinessPayrollSection> createState() => _BusinessPayrollSectionState();
}

class _BusinessPayrollSectionState extends State<BusinessPayrollSection> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PayrollController>().loadAllPayroll();
    });
  }

  String _formatPeriod(
    int month,
    int year,
  ) {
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

    if (month < 1 || month > 12) {
      return "$month/$year";
    }

    return "${months[month - 1]} $year";
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PayrollController>(
      builder: (
        context,
        controller,
        child,
      ) {
        final payrolls = controller.payrolls;
        final employeeController = context.watch<EmployeeController>();

        final pendingPayrolls = payrolls
            .where(
              (payroll) => payroll.paymentStatus.toLowerCase() == "pending",
            )
            .toList();

        final paidPayrolls = payrolls
            .where(
              (payroll) => payroll.paymentStatus.toLowerCase() == "paid",
            )
            .toList();

        final totalPayroll = payrolls.fold<double>(
          0,
          (sum, payroll) => sum + payroll.totalSalary,
        );

        final pendingTotal = pendingPayrolls.fold<double>(
          0,
          (sum, payroll) => sum + payroll.totalSalary,
        );

        final paidTotal = paidPayrolls.fold<double>(
          0,
          (sum, payroll) => sum + payroll.totalSalary,
        );

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.grey.shade200,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =========================
              // HEADER
              // =========================

              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF3FF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.payments_outlined,
                      color: Color(0xFF147BF7),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Payroll",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          "Manage employee salary and payments",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: controller.isLoading
                        ? null
                        : () {
                            final payrollController = context.read<PayrollController>();

                            payrollController.clearCreateError();
                            showDialog(
                              context: context,
                              builder: (_) => CreatePayrollDialog(
                                employees: employeeController.employees,
                              ),
                            ).then((result) {
                              if (result != null) {
                                controller.loadAllPayroll();
                              }
                            });
                          },
                    icon: const Icon(
                      Icons.add,
                      size: 18,
                    ),
                    label: const Text("Create Payroll"),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: "Refresh",
                    onPressed: controller.isLoading
                        ? null
                        : () {
                            controller.loadAllPayroll();
                          },
                    icon: const Icon(
                      Icons.refresh,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // =========================
              // LOADING
              // =========================

              if (controller.isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 40,
                  ),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                )

              // =========================
              // ERROR
              // =========================

              else if (controller.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 30,
                  ),
                  child: Center(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 40,
                          color: Colors.redAccent,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          controller.errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )

              // =========================
              // CONTENT
              // =========================

              else ...[
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        title: "Total Payroll",
                        value: rupiah(
                          totalPayroll,
                        ),
                        icon: Icons.account_balance_wallet_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSummaryCard(
                        title: "Pending",
                        value: rupiah(
                          pendingTotal,
                        ),
                        subtitle: "${pendingPayrolls.length} payroll",
                        icon: Icons.pending_actions_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSummaryCard(
                        title: "Paid",
                        value: rupiah(
                          paidTotal,
                        ),
                        subtitle: "${paidPayrolls.length} payroll",
                        icon: Icons.check_circle_outline,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                if (payrolls.isEmpty)
                  _buildEmptyState()
                else
                  _buildPayrollList(
                    payrolls,
                  ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required IconData icon,
    String? subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF147BF7),
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPayrollList(
    List<Payroll> payrolls,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Payroll History",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        ...payrolls.map(
          (payroll) {
            final isPaid = payroll.paymentStatus.toLowerCase() == "paid";

            return Container(
              margin: const EdgeInsets.only(
                bottom: 8,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade200,
                ),
                borderRadius: BorderRadius.circular(
                  12,
                ),
              ),
              child: Row(
                children: [
                  // EMPLOYEE
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          payroll.employeeName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          _formatPeriod(
                            payroll.periodMonth,
                            payroll.periodYear,
                          ),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // SALARY
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Total Salary",
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          rupiah(
                            payroll.totalSalary,
                          ),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // STATUS
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isPaid
                          ? const Color(
                              0xFFEAF8EF,
                            )
                          : const Color(
                              0xFFFFF4E5,
                            ),
                      borderRadius: BorderRadius.circular(
                        20,
                      ),
                    ),
                    child: Text(
                      isPaid ? "PAID" : "PENDING",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isPaid ? Colors.green : Colors.orange,
                      ),
                    ),
                  ),

                  const SizedBox(
                    width: 12,
                  ),

                  // ACTION
                  IconButton(
                    tooltip: "View Payroll",
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) {
                          return PayrollDetailDialog(
                            payroll: payroll,
                            employeeName: payroll.employeeName,
                            onMarkPaid: () async {
                              final payrollController = context.read<PayrollController>();

                              final result = await payrollController.markAsPaid(
                                payrollId: payroll.id,
                              );

                              if (!mounted) return null;

                              if (result == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      payrollController.errorMessage ?? "Failed to mark payroll as paid.",
                                    ),
                                  ),
                                );
                                return null;
                              }
                              return result;
                            },
                            onDelete: () async {
                              final controller = context.read<PayrollController>();
                              final result = await controller.deletePayroll(
                                payrollId: payroll.id,
                              );

                              if (!mounted) return false;

                              if (!result) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      controller.errorMessage ?? "Failed to delete payroll.",
                                    ),
                                  ),
                                );
                              }

                              return result;
                            },
                          );
                        },
                      );
                    },
                    icon: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 40,
      ),
      child: Column(
        children: [
          Icon(
            Icons.payments_outlined,
            size: 42,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          const Text(
            "No payroll records yet",
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            "Payroll records will appear here after they are created.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
