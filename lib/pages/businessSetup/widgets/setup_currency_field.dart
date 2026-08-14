import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class SetupCurrencyField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final ValueChanged<double>? onChanged;

  const SetupCurrencyField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    this.onChanged,
  });

  @override
  State<SetupCurrencyField> createState() => _SetupCurrencyFieldState();
}

class _SetupCurrencyFieldState extends State<SetupCurrencyField> {
  final NumberFormat formatter = NumberFormat("#,###", "id_ID");

  bool _formatting = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          decoration: InputDecoration(
            hintText: widget.hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xff147BF7),
                width: 2,
              ),
            ),
            prefixText: "Rp ",
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 16,
            ),
          ),
          onChanged: (value) {
            if (_formatting) return;

            _formatting = true;

            final raw = value.replaceAll(".", "");

            if (raw.isEmpty) {
              widget.onChanged?.call(0);
              _formatting = false;
              return;
            }

            final number = double.parse(raw);

            final formatted = formatter.format(number);

            widget.controller.value = TextEditingValue(
              text: formatted,
              selection: TextSelection.collapsed(
                offset: formatted.length,
              ),
            );

            widget.onChanged?.call(number);

            _formatting = false;
          },
        ),
      ],
    );
  }
}
