import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/pages/businessSetup/constants/business_constants.dart';
import 'package:sakuku_desktop/pages/controller/businnes_setup_controller.dart';
import 'package:sakuku_desktop/pages/businessSetup/widgets/setup_dropdown.dart';
import 'package:sakuku_desktop/pages/businessSetup/widgets/setup_stapper.dart';
import 'package:sakuku_desktop/pages/businessSetup/widgets/setup_textfield.dart';

class BusinessInfoStep extends StatelessWidget {
  const BusinessInfoStep({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BusinessSetupController>();
    return Center(
      child: SizedBox(
        width: 700,
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Business Setup",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 20),
                SetupStepper(
                  currentStep: 0,
                ),
                const SizedBox(height: 10),
                const Text(
                  "Business Information",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Let's start by telling us about your business.",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 35),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SetupTextField(
                        label: "Business Name *",
                        hint: "Sakuku Mart",
                        controller: controller.businessNameController,
                        onChanged: (value) {
                          controller.updateBusinessProfile(
                            businessName: value,
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: SetupTextField(
                        label: "Owner Name *",
                        hint: "John Doe",
                        controller: controller.ownerNameController,
                        onChanged: (value) {
                          controller.updateBusinessProfile(
                            ownerName: value,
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
                        label: "Phone",
                        hint: "08xxxxxxxxxx",
                        keyboardType: TextInputType.phone,
                        controller: controller.phoneController,
                        onChanged: (value) {
                          controller.updateBusinessProfile(
                            phone: value,
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: SetupTextField(
                          label: "Email",
                          hint: "business@email.com",
                          keyboardType: TextInputType.emailAddress,
                          controller: controller.emailController,
                          onChanged: (value) {
                            controller.updateBusinessProfile(
                              email: value,
                            );
                          }),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SetupDropdown(
                    label: "Business Type *",
                    items: BusinessConstants.businessTypes,
                    value: controller.businessType,
                    onChanged: (value) {
                      if (value == null) return;

                      controller.updateBusinessProfile(
                        businessType: value,
                      );
                    }),
                const SizedBox(height: 20),
                SetupTextField(
                    label: "Business Address",
                    hint: "Jl. Sudirman No.123...",
                    maxLines: 3,
                    controller: controller.addressController,
                    onChanged: (value) {
                      controller.updateBusinessProfile(
                        address: value,
                      );
                    }),
                const SizedBox(height: 35),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 160,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: controller.isBusinessInfoValid
                            ? () {
                                controller.nextStep();
                                print(controller.request.toJson());
                              }
                            : null,
                        child: const Text("Continue"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
