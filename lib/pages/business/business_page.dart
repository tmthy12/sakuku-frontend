import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/pages/business/business_employee_section.dart';
import 'package:sakuku_desktop/pages/business/business_expense_section.dart';
import 'package:sakuku_desktop/pages/business/business_payroll_rules_section.dart';
import 'package:sakuku_desktop/pages/business/business_payroll_section.dart';
import 'package:sakuku_desktop/pages/business/widgets/business_finance.dart';
import 'package:sakuku_desktop/pages/business/widgets/business_profile.dart';
import 'package:sakuku_desktop/pages/business/widgets/business_setting.dart';
import 'package:sakuku_desktop/pages/controller/business_controller.dart';

class BusinessPage extends StatelessWidget {
  const BusinessPage({super.key});

  @override
  Widget build(BuildContext context) {
    final businessController = context.watch<BusinessController>();
    final business = businessController.business;

    if (business == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),

            const SizedBox(height: 24),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BusinessProfileCard(
                  business: business,
                ),
                const SizedBox(width: 20),
                BusinessFinanceCard(
                  business: business,
                ),
              ],
            ),

            const SizedBox(height: 20),

            BusinessSettingCard(
              business: business,
            ),

            const SizedBox(height: 24),

            const BusinessExpenseSection(),
            const SizedBox(height: 24),
            const BusinessEmployeeSection(),
            const SizedBox(height: 24),

            const BusinessPayrollSection(),
            const SizedBox(height: 24),
            const BusinessPayrollRulesSection(),

            // future:
            // BusinessOperationalCard(...)
            // BusinessPayrollCard(...)
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Business Workspace",
          style: TextStyle(
            color: Color(0xFF147BF7),
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 4),
        Text(
          "Overview of your business",
          style: TextStyle(
            fontSize: 15,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
