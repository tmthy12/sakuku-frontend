import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/pages/businessSetup/widgets/review_summary_step.dart';

import '../controller/businnes_setup_controller.dart';

import 'widgets/business_finance_step.dart';
import 'widgets/business_info_step.dart';
import 'widgets/business_setting_step.dart';
import 'widgets/loading_screen.dart';
import 'widgets/success_screen.dart';
import 'widgets/welcome_screen.dart';

class BusinessSetupPage extends StatelessWidget {
  const BusinessSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BusinessSetupController(),
      child: const _Body(),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BusinessSetupController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 450),
        child: switch (controller.currentStep) {
          0 => const WelcomeScreen(),
          1 => const BusinessInfoStep(),
          2 => const BusinessFinanceStep(),
          3 => const BusinessSettingStep(),
          4 => const ReviewSummaryStep(),
          5 => const LoadingScreen(),
          6 => const SuccessScreen(),
          _ => const WelcomeScreen(),
        },
      ),
    );
  }
}
