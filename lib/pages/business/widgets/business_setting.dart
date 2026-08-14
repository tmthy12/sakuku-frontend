import 'package:flutter/material.dart';
import 'package:sakuku_desktop/models/business/response/business_setup_response.dart';
import 'package:sakuku_desktop/pages/business/manage/manage_setting.dart';

class BusinessSettingCard extends StatelessWidget {
  final BusinessSetupResponse business;

  const BusinessSettingCard({
    super.key,
    required this.business,
  });

  @override
  Widget build(BuildContext context) {
    final setting = business.setting;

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
          // HEADER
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
                  Icons.settings_outlined,
                  color: Color(0xFF147BF7),
                  size: 27,
                ),
              ),
              const SizedBox(width: 16),
              const Text(
                "Business Settings",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ],
          ),

          const SizedBox(height: 26),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // REGIONAL
              Expanded(
                child: _buildSettingSection(
                  title: "Regional",
                  children: [
                    _buildSettingRow(
                      Icons.currency_exchange,
                      "Currency",
                      setting.currency,
                    ),
                    _buildSettingRow(
                      Icons.access_time,
                      "Timezone",
                      setting.timezone,
                    ),
                    _buildSettingRow(
                      Icons.language,
                      "Language",
                      setting.language,
                    ),
                    _buildSettingRow(
                      Icons.calendar_today_outlined,
                      "Date Format",
                      setting.dateFormat,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 50),

              // BUSINESS RULES
              Expanded(
                child: _buildSettingSection(
                  title: "Business Rules",
                  children: [
                    _buildSettingRow(
                      Icons.inventory_2_outlined,
                      "Low Stock Threshold",
                      "${setting.lowStockThreshold}",
                    ),
                    _buildSettingRow(
                      Icons.receipt_long_outlined,
                      "Tax",
                      setting.taxEnabled ? "${setting.taxPercentage}%" : "Disabled",
                    ),
                    _buildSettingRow(
                      Icons.palette_outlined,
                      "Theme",
                      setting.theme,
                    ),
                    _buildSettingRow(
                      Icons.receipt_outlined,
                      "Receipt Footer",
                      setting.receiptFooter?.trim().isNotEmpty == true ? setting.receiptFooter!.trim() : "Not configured",
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ManageSettingPage(),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF6F4DBD),
                side: BorderSide(
                  color: Colors.grey.shade500,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: const Text(
                "Manage Settings",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildSettingRow(
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(
            icon,
            size: 22,
            color: Colors.grey.shade400,
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 170,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
