import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/pages/controller/businnes_setup_controller.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<BusinessSetupController>();

    return Center(
      child: SizedBox(
        width: 650,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/logo6.png",
              width: 90,
            ),
            const SizedBox(height: 25),
            const Text(
              "Business Intelligence Platform",
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              "Let's build your business workspace in just a few minutes.",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "Before using Sakuku,\nlet's setup your business workspace.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 50),
            SizedBox(
              width: 220,
              height: 50,
              child: ElevatedButton(
                onPressed: controller.nextStep,
                child: const Text(
                  "Get Started 🚀",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
