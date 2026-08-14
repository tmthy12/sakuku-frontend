import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/pages/controller/businnes_setup_controller.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BusinessSetupController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SizedBox(
          width: 650,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 110,
              ),
              const SizedBox(height: 30),
              const Text(
                "Workspace Created!",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Everything is ready.\nYou can now start managing your business with Sakuku.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 45),
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color(0xffF8F7FC),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: Colors.grey.shade200,
                  ),
                ),
                child: Column(
                  children: [
                    _SummaryRow(
                      title: "Business",
                      value: controller.request.profile.businessName,
                    ),
                    const Divider(),
                    _SummaryRow(
                      title: "Owner",
                      value: controller.request.profile.ownerName,
                    ),
                    const Divider(),
                    _SummaryRow(
                      title: "Currency",
                      value: controller.request.setting.currency,
                    ),
                    const Divider(),
                    _SummaryRow(
                      title: "Timezone",
                      value: controller.request.setting.timezone,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 250,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // context.read<AuthController>().compalteBusinessSetup();
                  },
                  child: const Text(
                    "Launch Dashboard 🚀",
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String title;
  final String value;

  const _SummaryRow({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.grey.shade600,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        )
      ],
    );
  }
}
