import 'package:sakuku_desktop/models/business/setup/business_finance_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_profile_model.dart';
import 'package:sakuku_desktop/models/business/setup/business_setting_model.dart';

class BusinessSetupResponse {
  final BusinessProfileResponse profile;
  final BusinessFinanceResponse finance;
  final BusinessSettingResponse setting;

  BusinessSetupResponse({
    required this.profile,
    required this.finance,
    required this.setting,
  });

  factory BusinessSetupResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return BusinessSetupResponse(
      profile: BusinessProfileResponse.fromJson(
        json["profile"],
      ),
      finance: BusinessFinanceResponse.fromJson(
        json["finance"],
      ),
      setting: BusinessSettingResponse.fromJson(
        json["setting"],
      ),
    );
  }
}
