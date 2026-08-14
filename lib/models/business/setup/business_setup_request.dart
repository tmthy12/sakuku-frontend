import 'business_finance_model.dart';
import 'business_profile_model.dart';
import 'business_setting_model.dart';

class BusinessSetupRequest {
  BusinessProfileModel profile;

  BusinessFinanceModel finance;

  BusinessSettingModel setting;

  BusinessSetupRequest({
    required this.profile,
    required this.finance,
    required this.setting,
  });

  Map<String, dynamic> toJson() {
    return {
      "profile": profile.toJson(),
      "finance": finance.toJson(),
      "setting": setting.toJson(),
    };
  }
}
