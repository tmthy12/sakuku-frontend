import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/response/business_setting_response_model.dart';
import 'package:sakuku_desktop/pages/controller/business_controller.dart';

class ManageSettingPage extends StatefulWidget {
  const ManageSettingPage({super.key});

  @override
  State<ManageSettingPage> createState() => _ManageSettingPageState();
}

class _ManageSettingPageState extends State<ManageSettingPage> {
  final _formKey = GlobalKey<FormState>();

  late String _currency;
  late String _timezone;
  late String _language;
  late String _theme;
  late String _dateFormat;

  late bool _taxEnabled;

  late final TextEditingController _lowStockController;

  late final TextEditingController _taxPercentageController;

  late final TextEditingController _receiptFooterController;

  @override
  void initState() {
    super.initState();

    final business = context.read<BusinessController>().business;

    final setting = business?.setting;

    _currency = setting?.currency ?? "IDR";
    _timezone = setting?.timezone ?? "Asia/Jakarta";
    _language = setting?.language ?? "id";
    _theme = setting?.theme ?? "light";
    _dateFormat = setting?.dateFormat ?? "dd/MM/yyyy";

    _taxEnabled = setting?.taxEnabled ?? false;

    _lowStockController = TextEditingController(
      text: setting?.lowStockThreshold.toString() ?? "3",
    );

    _taxPercentageController = TextEditingController(
      text: setting?.taxPercentage.toString() ?? "11",
    );

    _receiptFooterController = TextEditingController(
      text: setting?.receiptFooter ?? "",
    );
  }

  @override
  void dispose() {
    _lowStockController.dispose();
    _taxPercentageController.dispose();
    _receiptFooterController.dispose();

    super.dispose();
  }

  Future<void> _saveSetting() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final controller = context.read<BusinessController>();

    final payload = BusinessSettingUpdate(
      currency: _currency,
      timezone: _timezone,
      language: _language,
      theme: _theme,
      dateFormat: _dateFormat,
      lowStockThreshold: int.parse(
        _lowStockController.text,
      ),
      taxEnabled: _taxEnabled,
      taxPercentage: double.parse(
        _taxPercentageController.text,
      ),
      receiptFooter: _receiptFooterController.text,
    );

    final success = await controller.updateSetting(payload);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Business setting updated successfully",
          ),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.errorMessage ?? "Failed to update setting",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BusinessController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
          vertical: 28,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 850,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Manage Settings",
                    style: TextStyle(
                      color: Color(0xFF147BF7),
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Configure how Sakuku behaves for your business",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildGeneralSection(),
                  const SizedBox(height: 20),
                  _buildInventorySection(),
                  const SizedBox(height: 20),
                  _buildTaxSection(),
                  const SizedBox(height: 20),
                  _buildReceiptSection(),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: controller.isLoading ? null : () => Navigator.pop(context),
                        child: const Text("Cancel"),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: controller.isLoading ? null : _saveSetting,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF147BF7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 16,
                          ),
                        ),
                        child: controller.isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                "Save Changes",
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGeneralSection() {
    return _section(
      title: "General",
      children: [
        Row(
          children: [
            Expanded(
              child: _dropdown(
                label: "Currency",
                value: _currency,
                items: const [
                  "IDR"
                ],
                onChanged: (value) {
                  setState(() {
                    _currency = value!;
                  });
                },
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: _dropdown(
                label: "Timezone",
                value: _timezone,
                items: const [
                  "Asia/Jakarta",
                  "Asia/Makassar",
                  "Asia/Jayapura",
                ],
                onChanged: (value) {
                  setState(() {
                    _timezone = value!;
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: _dropdown(
                label: "Language",
                value: _language,
                items: const [
                  "id",
                  "en"
                ],
                onChanged: (value) {
                  setState(() {
                    _language = value!;
                  });
                },
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: _dropdown(
                label: "Date Format",
                value: _dateFormat,
                items: const [
                  "dd/MM/yyyy",
                  "MM/dd/yyyy",
                  "yyyy-MM-dd",
                ],
                onChanged: (value) {
                  setState(() {
                    _dateFormat = value!;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInventorySection() {
    return _section(
      title: "Inventory",
      children: [
        TextFormField(
          controller: _lowStockController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Low Stock Threshold",
            helperText: "Products at or below this quantity are considered low stock.",
          ),
          validator: (value) {
            final number = int.tryParse(value ?? "");

            if (number == null || number < 0) {
              return "Enter a valid threshold";
            }

            return null;
          },
        ),
      ],
    );
  }

  Widget _buildTaxSection() {
    return _section(
      title: "Tax",
      children: [
        Material(
          color: Colors.transparent,
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text("Enable Tax"),
            subtitle: const Text(
              "Apply tax configuration to transactions.",
            ),
            value: _taxEnabled,
            onChanged: (value) {
              setState(() {
                _taxEnabled = value;
              });
            },
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: _taxPercentageController,
          enabled: _taxEnabled,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          decoration: const InputDecoration(
            labelText: "Tax Percentage",
            suffixText: "%",
          ),
          validator: (value) {
            if (!_taxEnabled) return null;

            final number = double.tryParse(value ?? "");

            if (number == null || number < 0 || number > 100) {
              return "Enter a percentage between 0 and 100";
            }

            return null;
          },
        ),
      ],
    );
  }

  Widget _buildReceiptSection() {
    return _section(
      title: "Receipt",
      children: [
        TextFormField(
          controller: _receiptFooterController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: "Receipt Footer",
            hintText: "Example: Thank you for shopping with us",
            helperText: "This message will appear at the bottom of receipts.",
          ),
        ),
      ],
    );
  }

  Widget _section({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
      ),
      items: items.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
