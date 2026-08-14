import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/pages/controller/businnes_setup_controller.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(seconds: 3),
      () {
        if (!mounted) return;

        context.read<BusinessSetupController>().finishSetup();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SizedBox(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const FlutterLogo(size: 90),
              const SizedBox(height: 40),
              const Text(
                "Creating Workspace",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Please wait while Sakuku prepares everything for your business.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 45),
              const LinearProgressIndicator(),
              const SizedBox(height: 40),
              const _LoadingItem(
                done: true,
                text: "Business Profile",
              ),
              const SizedBox(height: 12),
              const _LoadingItem(
                done: true,
                text: "Financial Baseline",
              ),
              const SizedBox(height: 12),
              const _LoadingItem(
                done: true,
                text: "Business Preferences",
              ),
              const SizedBox(height: 12),
              const _LoadingItem(
                done: false,
                text: "Generating Workspace...",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingItem extends StatelessWidget {
  final bool done;
  final String text;

  const _LoadingItem({
    required this.done,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          done ? Icons.check_circle : Icons.autorenew,
          color: done ? Colors.green : Colors.blue,
        ),
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(fontSize: 15),
        )
      ],
    );
  }
}
