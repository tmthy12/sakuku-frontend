import 'package:flutter/material.dart';
import 'package:sakuku_desktop/models/business/response/business_setup_response.dart';
import 'package:sakuku_desktop/pages/business/manage/manage_finance.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class BusinessFinanceCard extends StatelessWidget {
  final BusinessSetupResponse business;

  const BusinessFinanceCard({
    super.key,
    required this.business,
  });

  @override
  Widget build(BuildContext context) {
    final finance = business.finance;

    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: 450,
      ),
      child: Container(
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
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF3FF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: Color(0xFF147BF7),
                    size: 27,
                  ),
                ),
                const SizedBox(width: 16),
                const Text(
                  "Financial Overview",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Current Cash
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F8FF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Current Cash",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    rupiah(finance.currentCash),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF147BF7),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            _financeRow(
              icon: Icons.savings_outlined,
              label: "Initial Capital",
              value: rupiah(finance.initialCapital),
            ),

            const SizedBox(height: 14),

            _financeRow(
              icon: Icons.trending_up,
              label: "Monthly Profit Target",
              value: rupiah(finance.monthlyProfitTarget),
            ),

            const SizedBox(height: 14),

            _financeRow(
              icon: Icons.shield_outlined,
              label: "Emergency Fund",
              value: rupiah(finance.emergencyFund),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 44,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ManageFinancePage(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color: Color(0xFF8F8F98),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: const Text(
                  "Manage Finance",
                  style: TextStyle(
                    color: Color(0xFF6B4FB3),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _financeRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 21,
          color: Colors.grey.shade500,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
