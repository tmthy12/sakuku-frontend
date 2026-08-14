import 'package:flutter/material.dart';
import 'package:sakuku_desktop/api/pipe_api.dart';
import 'package:sakuku_desktop/models/business/setup/business_finance_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_profile_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_setting_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_setup_request.dart';

class BusinessSetupController extends ChangeNotifier {
  int currentStep = 0;

  bool isLoading = false;

  final businessNameController = TextEditingController();

  final ownerNameController = TextEditingController();

  final phoneController = TextEditingController();

  final emailController = TextEditingController();

  final addressController = TextEditingController();

  final initialCapitalController = TextEditingController();
  final currentCashController = TextEditingController();
  final monthlyProfitController = TextEditingController();
  final emergencyFundController = TextEditingController();

  String currency = "IDR";
  String timezone = "Asia/Jakarta";
  String language = "id";
  String dateFormat = "dd/MM/yyyy";

  bool taxEnabled = false;

  final lowStockController = TextEditingController(text: "10");
  final taxController = TextEditingController(text: "11");
  final receiptFooterController = TextEditingController();

  final BusinessSetupRequest request = BusinessSetupRequest(
    profile: BusinessProfileModel(),
    finance: BusinessFinanceModel(),
    setting: BusinessSettingModel(),
  );

  final BusinessApiService _service = BusinessApiService();

  String businessType = "Retail Store";
  void setBusinessType(String value) {
    businessType = value;
    notifyListeners();
  }

  void nextStep() {
    if (currentStep < 6) {
      currentStep++;
      notifyListeners();
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
      notifyListeners();
    }
  }

  bool get isBusinessInfoValid {
    return businessNameController.text.trim().isNotEmpty && ownerNameController.text.trim().isNotEmpty && businessType.isNotEmpty;
  }

  BusinessSetupController() {
    businessNameController.addListener(_onChanged);
    ownerNameController.addListener(_onChanged);
  }

  void _onChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    businessNameController.dispose();
    ownerNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    addressController.dispose();
    lowStockController.dispose();
    taxController.dispose();
    receiptFooterController.dispose();
    super.dispose();
  }

  void goTo(int index) {
    currentStep = index;
    notifyListeners();
  }

  Future<bool> finishSetup() async {
    isLoading = true;
    notifyListeners();

    final success = await _service.setupBusiness(
      request: request,
    );

    isLoading = false;

    if (!success) {
      notifyListeners();
      return false;
    }

    currentStep = 6;

    notifyListeners();
    return true;
  }

  void updateBusinessProfile({
    String? businessName,
    String? ownerName,
    String? phone,
    String? email,
    String? address,
    String? businessType,
  }) {
    if (businessName != null) {
      request.profile.businessName = businessName;
    }

    if (ownerName != null) {
      request.profile.ownerName = ownerName;
    }

    if (phone != null) {
      request.profile.phone = phone;
    }

    if (email != null) {
      request.profile.email = email;
    }

    if (address != null) {
      request.profile.address = address;
    }

    if (businessType != null) {
      request.profile.businessType = businessType;
    }

    notifyListeners();
  }

  void updateBusinessFinance({
    double? initialCapital,
    double? currentCash,
    double? monthlyProfitTarget,
    double? emergencyFund,
  }) {
    print("UPDATE FINANCE");
    if (initialCapital != null) {
      request.finance.initialCapital = initialCapital;
    }

    if (currentCash != null) {
      request.finance.currentCash = currentCash;
    }

    if (monthlyProfitTarget != null) {
      request.finance.monthlyProfitTarget = monthlyProfitTarget;
    }

    if (emergencyFund != null) {
      request.finance.emergencyFund = emergencyFund;
    }

    notifyListeners();
  }

  void updateBusinessSetting({
    String? currency,
    String? timezone,
    String? language,
    String? dateFormat,
    int? lowStockThreshold,
    bool? taxEnabled,
    double? taxPercentage,
    String? receiptFooter,
  }) {
    if (currency != null) {
      this.currency = currency;
      request.setting.currency = currency;
    }

    if (timezone != null) {
      this.timezone = timezone;
      request.setting.timezone = timezone;
    }

    if (language != null) {
      this.language = language;
      request.setting.language = language;
    }

    if (dateFormat != null) {
      this.dateFormat = dateFormat;
      request.setting.dateFormat = dateFormat;
    }

    if (lowStockThreshold != null) {
      request.setting.lowStockThreshold = lowStockThreshold;
    }

    if (taxEnabled != null) {
      this.taxEnabled = taxEnabled;
      request.setting.taxEnabled = taxEnabled;
    }

    if (taxPercentage != null) {
      request.setting.taxPercentage = taxPercentage;
    }

    if (receiptFooter != null) {
      request.setting.receiptFooter = receiptFooter;
    }

    notifyListeners();
  }
}
