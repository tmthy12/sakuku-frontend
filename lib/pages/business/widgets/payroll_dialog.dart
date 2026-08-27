import 'package:flutter/material.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class PayrollDetailDialog extends StatelessWidget {
  final Payroll payroll;
  final String employeeName;
  final Future<Payroll?> Function()? onMarkPaid;
  final Future<bool> Function()? onDelete;

  const PayrollDetailDialog({
    super.key,
    required this.payroll,
    required this.employeeName,
    this.onMarkPaid,
    this.onDelete,
  });

  String _formatPeriod() {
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

    if (payroll.periodMonth < 1 || payroll.periodMonth > 12) {
      return "${payroll.periodMonth}/${payroll.periodYear}";
    }

    return "${months[payroll.periodMonth - 1]} ${payroll.periodYear}";
  }

  bool get _isPaid => payroll.paymentStatus.toLowerCase() == "paid";

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 520,
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =========================
              // HEADER
              // =========================

              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF3FF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.payments_outlined,
                      color: Color(0xFF147BF7),
                      size: 25,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          employeeName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _formatPeriod(),
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(),
                ],
              ),

              const SizedBox(height: 24),

              // =========================
              // SALARY BREAKDOWN
              // =========================

              const Text(
                "Salary Breakdown",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 12),

              _buildAmountRow(
                label: "Basic Salary",
                amount: payroll.basicSalary,
              ),

              const SizedBox(height: 10),

              _buildAmountRow(
                label: "Bonus",
                amount: payroll.bonus,
                positive: true,
              ),

              const SizedBox(height: 10),

              _buildAmountRow(
                label: "Deduction",
                amount: payroll.deduction,
                positive: false,
              ),

              const SizedBox(height: 16),

              Divider(
                color: Colors.grey.shade300,
              ),

              const SizedBox(height: 12),

              // =========================
              // TOTAL
              // =========================

              Row(
                children: [
                  const Expanded(
                    child: Text(
                      "Total Salary",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    rupiah(
                      payroll.totalSalary,
                    ),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF147BF7),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // =========================
              // PAYMENT INFO
              // =========================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.shade200,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Payment Information",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildInfoRow(
                      "Employee ID",
                      "#${payroll.employeeId}",
                    ),
                    _buildInfoRow(
                      "Period",
                      _formatPeriod(),
                    ),
                    _buildInfoRow(
                      "Payment Status",
                      payroll.paymentStatus,
                    ),
                    _buildInfoRow(
                      "Create at",
                      formatDate2(payroll.createdAt),
                    ),
                    if (payroll.paymentDate != null)
                      _buildInfoRow(
                        "Payment Date",
                        formatDate2(
                          payroll.paymentDate!,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // =========================
              // ACTION
              // =========================

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!_isPaid && onDelete != null) ...[
                    OutlinedButton.icon(
                      onPressed: () async {
                        final confirmed = await _showDeleteConfirmation(context);

                        if (!confirmed) return;

                        final result = await onDelete?.call();

                        if (!context.mounted) return;

                        if (result == true) {
                          Navigator.of(context).pop(true);
                        }
                      },
                      icon: const Icon(
                        Icons.delete_outline,
                        size: 18,
                      ),
                      label: const Text("Delete"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(
                          color: Colors.red,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "Close",
                    ),
                  ),
                  if (!_isPaid && onMarkPaid != null) ...[
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final result = await onMarkPaid?.call();

                        if (!context.mounted) return;

                        if (result != null) {
                          Navigator.of(context).pop(result);
                        }
                      },
                      icon: const Icon(
                        Icons.check_circle_outline,
                        size: 18,
                      ),
                      label: const Text(
                        "Mark as Paid",
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF147BF7),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge() {
    final paid = _isPaid;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: paid ? const Color(0xFFEAF8EF) : const Color(0xFFFFF4E5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        paid ? "PAID" : "PENDING",
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: paid ? Colors.green : Colors.orange,
        ),
      ),
    );
  }

  Widget _buildAmountRow({
    required String label,
    required double amount,
    bool? positive,
  }) {
    final isPositive = positive == true;

    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
        ),
        Text(
          positive == null ? rupiah(amount) : "${isPositive ? '+' : '-'} ${rupiah(amount)}",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: positive == null
                ? Colors.black87
                : isPositive
                    ? Colors.green
                    : Colors.redAccent,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 7,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> _showDeleteConfirmation(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Delete Payroll?"),
          content: Text(
            "Payroll for $employeeName (${_formatPeriod()}) will be deleted. "
            "This action cannot be undone.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }
}
