import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/models/business/response/business_finance_response_model.dart';

import 'package:sakuku_desktop/pages/controller/business_controller.dart';
import 'package:sakuku_desktop/utils/auto_rupiah.dart';
import 'package:sakuku_desktop/utils/helper_page.dart';

class ManageFinancePage extends StatefulWidget {
  const ManageFinancePage({super.key});

  @override
  State<ManageFinancePage> createState() => _ManageFinancePageState();
}

class _ManageFinancePageState extends State<ManageFinancePage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _initialCapitalController;
  late final TextEditingController _currentCashController;
  late final TextEditingController _monthlyProfitTargetController;
  late final TextEditingController _emergencyFundController;

  @override
  void initState() {
    super.initState();

    final business = context.read<BusinessController>().business;

    final finance = business?.finance;

    _initialCapitalController = TextEditingController(
      text: rupiah(finance?.initialCapital),
    );

    _currentCashController = TextEditingController(
      text: rupiah(finance?.currentCash),
    );

    _monthlyProfitTargetController = TextEditingController(
      text: rupiah(finance?.monthlyProfitTarget),
    );

    _emergencyFundController = TextEditingController(
      text: rupiah(finance?.emergencyFund),
    );
  }

  @override
  void dispose() {
    _initialCapitalController.dispose();
    _currentCashController.dispose();
    _monthlyProfitTargetController.dispose();
    _emergencyFundController.dispose();

    super.dispose();
  }

  Future<void> _saveFinance() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final controller = context.read<BusinessController>();

    final payload = BusinessFinanceUpdate(
      initialCapital: parseRupiahD(
        _initialCapitalController.text,
      ),
      currentCash: parseRupiahD(
        _currentCashController.text,
      ),
      monthlyProfitTarget: parseRupiahD(
        _monthlyProfitTargetController.text,
      ),
      emergencyFund: parseRupiahD(
        _emergencyFundController.text,
      ),
    );

    final success = await controller.updateFinance(payload);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Financial information updated successfully",
          ),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.errorMessage ?? "Failed to update financial information",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<BusinessController>().isLoading;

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
                  _buildHeader(),
                  const SizedBox(height: 32),
                  _buildFinanceSection(),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: isLoading ? null : () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                        ),
                        child: const Text("Cancel"),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: isLoading ? null : _saveFinance,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF147BF7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 16,
                          ),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text("Save Changes"),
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

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Manage Finance",
          style: TextStyle(
            color: Color(0xFF147BF7),
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          "Update your business financial information",
          style: TextStyle(
            fontSize: 15,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildFinanceSection() {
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
          const Text(
            "Financial Information",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: _buildMoneyField(
                  label: "Initial Capital",
                  controller: _initialCapitalController,
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: _buildMoneyField(
                  label: "Current Cash",
                  controller: _currentCashController,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _buildMoneyField(
                  label: "Monthly Profit Target",
                  controller: _monthlyProfitTargetController,
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: _buildMoneyField(
                  label: "Emergency Fund",
                  controller: _emergencyFundController,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMoneyField({
    required String label,
    required TextEditingController controller,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        CurrencyInputFormatter(),
      ],
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF147BF7),
            width: 1.5,
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "$label is required";
        }

        final number = parseRupiahD(value);

        if (number == null) {
          return "Enter a valid amount";
        }

        if (number < 0) {
          return "Amount cannot be negative";
        }

        return null;
      },
    );
  }
}
