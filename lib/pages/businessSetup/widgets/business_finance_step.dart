import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/pages/controller/businnes_setup_controller.dart';
import 'setup_currency_field.dart';
import 'setup_stapper.dart';

class BusinessFinanceStep extends StatelessWidget {
  const BusinessFinanceStep({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BusinessSetupController>();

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
              currentStep: 1,
            ),
            const SizedBox(height: 35),
            const Text(
              "Business Finance",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Let's setup your financial baseline.",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: SetupCurrencyField(
                    label: "Initial Capital *",
                    hint: "50.000.000",
                    controller: controller.initialCapitalController,
                    onChanged: (value) {
                      controller.updateBusinessFinance(
                        initialCapital: value,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: SetupCurrencyField(
                    label: "Current Cash *",
                    hint: "30.000.000",
                    controller: controller.currentCashController,
                    onChanged: (value) {
                      controller.updateBusinessFinance(
                        currentCash: value,
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: SetupCurrencyField(
                    label: "Monthly Profit Target",
                    hint: "10.000.000",
                    controller: controller.monthlyProfitController,
                    onChanged: (value) {
                      controller.updateBusinessFinance(
                        monthlyProfitTarget: value,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: SetupCurrencyField(
                    label: "Emergency Fund",
                    hint: "5.000.000",
                    controller: controller.emergencyFundController,
                    onChanged: (value) {
                      controller.updateBusinessFinance(
                        emergencyFund: value,
                      );
                    },
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () {
                    controller.previousStep();
                  },
                  child: const Text("← Back"),
                ),
                ElevatedButton(
                  onPressed: () {
                    controller.nextStep();
                    print(controller.request.toJson());
                  },
                  child: const Text("Continue →"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
