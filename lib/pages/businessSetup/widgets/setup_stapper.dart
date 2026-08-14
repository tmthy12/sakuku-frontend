import 'package:flutter/material.dart';

class SetupStepper extends StatelessWidget {
  final int currentStep;

  const SetupStepper({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    final steps = [
      "Business",
      "Finance",
      "Settings",
    ];

    return Row(
      children: List.generate(
        steps.length * 2 - 1,
        (index) {
          if (index.isEven) {
            final stepIndex = index ~/ 2;
            final active = stepIndex <= currentStep;

            return Expanded(
              flex: 0,
              child: Column(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: active ? const Color(0xFF147BF7) : Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    steps[stepIndex],
                    style: TextStyle(
                      fontSize: 12,
                      color: active ? Colors.black : Colors.grey,
                    ),
                  )
                ],
              ),
            );
          }

          final active = (index ~/ 2) < currentStep;

          return Expanded(
            child: Container(
              height: 3,
              color: active ? const Color(0xFF147BF7) : Colors.grey.shade300,
            ),
          );
        },
      ),
    );
  }
}
