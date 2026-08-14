import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/pages/auth/controller/auth_controller.dart';

import '../../controller/businnes_setup_controller.dart';
import 'review_section.dart';
import 'review_tile.dart';
import 'setup_stapper.dart';

class ReviewSummaryStep extends StatelessWidget {
  const ReviewSummaryStep({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BusinessSetupController>();

    final profile = controller.request.profile;
    final finance = controller.request.finance;
    final setting = controller.request.setting;

    final currency = NumberFormat.currency(
      locale: "id_ID",
      symbol: "Rp",
      decimalDigits: 0,
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 60,
          vertical: 35,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SetupStepper(
              currentStep: 3,
            ),
            const SizedBox(height: 35),
            const Text(
              "Review Workspace",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Review everything before creating your workspace.",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView(
                children: [
                  ReviewSection(
                    title: "🏪 Business Profile",
                    children: [
                      ReviewTile(
                        label: "Business Name",
                        value: profile.businessName,
                      ),
                      ReviewTile(
                        label: "Owner",
                        value: profile.ownerName,
                      ),
                      ReviewTile(
                        label: "Business Type",
                        value: profile.businessType,
                      ),
                      ReviewTile(
                        label: "Phone",
                        value: profile.phone,
                      ),
                      ReviewTile(
                        label: "Email",
                        value: profile.email,
                      ),
                      ReviewTile(
                        label: "Address",
                        value: profile.address,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ReviewSection(
                    title: "💰 Financial Baseline",
                    children: [
                      ReviewTile(
                        label: "Initial Capital",
                        value: currency.format(finance.initialCapital),
                      ),
                      ReviewTile(
                        label: "Current Cash",
                        value: currency.format(finance.currentCash),
                      ),
                      ReviewTile(
                        label: "Monthly Target",
                        value: currency.format(finance.monthlyProfitTarget),
                      ),
                      ReviewTile(
                        label: "Emergency Fund",
                        value: currency.format(finance.emergencyFund),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ReviewSection(
                    title: "⚙ Business Preferences",
                    children: [
                      ReviewTile(
                        label: "Currency",
                        value: setting.currency,
                      ),
                      ReviewTile(
                        label: "Timezone",
                        value: setting.timezone,
                      ),
                      ReviewTile(
                        label: "Language",
                        value: setting.language,
                      ),
                      ReviewTile(
                        label: "Date Format",
                        value: setting.dateFormat,
                      ),
                      ReviewTile(
                        label: "Low Stock",
                        value: setting.lowStockThreshold.toString(),
                      ),
                      ReviewTile(
                        label: "Tax",
                        value: setting.taxEnabled ? "Enabled (${setting.taxPercentage}%)" : "Disabled",
                      ),
                      ReviewTile(
                        label: "Receipt Footer",
                        value: setting.receiptFooter,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () {
                    controller.previousStep();
                  },
                  child: const Text(
                    "← Back",
                  ),
                ),
                ElevatedButton(
                  onPressed: controller.isLoading
                      ? null
                      : () async {
                          final success = await controller.finishSetup();

                          if (!context.mounted) return;

                          if (!success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Gagal menyimpan business"),
                              ),
                            );
                            return;
                          }
                          await context.read<AuthController>().refreshCurrentUser();
                        },
                  child: const Text(
                    "Create Workspace 🚀",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
