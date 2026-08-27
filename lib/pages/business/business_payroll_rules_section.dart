import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_rules.dart';
import 'package:sakuku_desktop/pages/business/widgets/payroll_rules_dialog.dart';
import 'package:sakuku_desktop/pages/controller/payroll_rules_controller.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class BusinessPayrollRulesSection extends StatefulWidget {
  const BusinessPayrollRulesSection({
    super.key,
  });

  @override
  State<BusinessPayrollRulesSection> createState() => _BusinessPayrollRulesSectionState();
}

class _BusinessPayrollRulesSectionState extends State<BusinessPayrollRulesSection> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PayrollRulesController>().loadRules();
    });
  }

  Future<void> _openRulesDialog({
    PayrollRulesModel? rules,
  }) async {
    await showDialog(
      context: context,
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<PayrollRulesController>(),
        child: PayrollRulesDialog(
          rules: rules,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PayrollRulesController>(
      builder: (context, controller, _) {
        if (controller.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (controller.error != null && !controller.hasRules) {
          return _buildError(
            context,
            controller,
          );
        }

        if (!controller.hasRules) {
          return _buildEmpty(
            context,
            controller,
          );
        }

        return _buildRulesCard(
          context,
          controller.rules!,
        );
      },
    );
  }

  Widget _buildEmpty(
    BuildContext context,
    PayrollRulesController controller,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.rule_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Payroll Rules",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Configure how employee payroll is calculated.",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              _openRulesDialog();
            },
            icon: const Icon(Icons.add),
            label: const Text("Set Payroll Rules"),
          ),
        ],
      ),
    );
  }

  Widget _buildRulesCard(
    BuildContext context,
    PayrollRulesModel rules,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.rule_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Payroll Rules",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Business payroll configuration",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                    ),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  _openRulesDialog(
                    rules: rules,
                  );
                },
                icon: const Icon(Icons.edit_outlined),
                label: const Text("Edit Rules"),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _buildRuleItem(
                context,
                icon: Icons.event_available_outlined,
                label: "Attendance Deduction",
                value: rules.attendanceDeductionEnabled ? "Enabled" : "Disabled",
              ),
              if (rules.attendanceDeductionEnabled)
                _buildRuleItem(
                  context,
                  icon: Icons.tune_outlined,
                  label: "Deduction Type",
                  value: _formatType(
                    rules.attendanceDeductionType,
                  ),
                ),
              if (rules.attendanceDeductionEnabled)
                _buildRuleItem(
                  context,
                  icon: Icons.money_outlined,
                  label: "Deduction Amount",
                  value: rupiah(
                    rules.attendanceDeductionAmount,
                  ),
                ),
              _buildRuleItem(
                context,
                icon: Icons.calendar_month_outlined,
                label: "Working Days / Month",
                value: "${rules.workingDaysPerMonth} days",
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRuleItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(.35),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(
    BuildContext context,
    PayrollRulesController controller,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.error.withOpacity(.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              controller.error!,
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
          TextButton(
            onPressed: controller.loadRules,
            child: const Text("Retry"),
          ),
        ],
      ),
    );
  }

  String _formatType(String value) {
    switch (value) {
      case "fixed":
        return "Fixed";
      case "daily":
        return "Daily";
      case "percentage":
        return "Percentage";
      default:
        return value;
    }
  }
}
