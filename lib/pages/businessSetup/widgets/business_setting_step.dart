import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/pages/businessSetup/constants/business_constants.dart';
import 'package:sakuku_desktop/pages/businessSetup/widgets/setup_textfield.dart';

import '../../controller/businnes_setup_controller.dart';
import 'setup_dropdown.dart';
import 'setup_stapper.dart';
import 'setup_switch_tile.dart';

class BusinessSettingStep extends StatelessWidget {
  const BusinessSettingStep({super.key});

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
            SetupStepper(
              currentStep: controller.currentStep - 1,
            ),
            const SizedBox(height: 35),
            const Text(
              "Business Preferences",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Customize how Sakuku works for your business.",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: SetupDropdown(
                    label: "Currency",
                    items: BusinessConstants.currencies,
                    value: controller.currency,
                    onChanged: (value) => controller.updateBusinessSetting(
                      currency: value!,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: SetupDropdown(
                    label: "Timezone",
                    items: BusinessConstants.timezones,
                    value: controller.timezone,
                    onChanged: (value) {
                      if (value == null) return;

                      controller.updateBusinessSetting(
                        timezone: value,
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
                  child: SetupDropdown(
                    label: "Language",
                    items: BusinessConstants.languages,
                    value: controller.language,
                    onChanged: (value) {
                      if (value == null) return;

                      controller.updateBusinessSetting(
                        language: value,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: SetupDropdown(
                    label: "Date Format",
                    items: BusinessConstants.dateFormats,
                    value: controller.dateFormat,
                    onChanged: (value) {
                      if (value == null) return;

                      controller.updateBusinessSetting(
                        dateFormat: value,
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
                  child: SetupTextField(
                    label: "Low Stock Threshold",
                    hint: "10",
                    keyboardType: TextInputType.number,
                    controller: controller.lowStockController,
                    onChanged: (value) {
                      controller.updateBusinessSetting(
                        lowStockThreshold: int.tryParse(value) ?? 10,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: SetupTextField(
                    label: "Receipt Footer",
                    hint: "Thank You!",
                    controller: controller.receiptFooterController,
                    onChanged: (value) {
                      controller.updateBusinessSetting(
                        receiptFooter: value,
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            SetupSwitchTile(
              title: "Enable Tax",
              value: controller.taxEnabled,
              onChanged: (value) {
                controller.updateBusinessSetting(
                  taxEnabled: value,
                );
              },
            ),
            if (controller.taxEnabled) ...[
              const SizedBox(height: 20),
              SizedBox(
                width: 250,
                child: SetupTextField(
                  label: "Tax Percentage",
                  hint: "11",
                  keyboardType: TextInputType.number,
                  controller: controller.taxController,
                  onChanged: (value) {
                    controller.updateBusinessSetting(
                      taxPercentage: double.tryParse(value) ?? 11,
                    );
                  },
                ),
              ),
            ],
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: controller.previousStep,
                  child: const Text("← Back"),
                ),
                ElevatedButton(
                  onPressed: () {
                    controller.nextStep();
                  },
                  child: const Text("Finish 🚀"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
