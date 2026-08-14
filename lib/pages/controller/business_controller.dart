import 'package:flutter/material.dart';
import 'package:sakuku_desktop/api/pipe_api.dart';
import 'package:sakuku_desktop/models/business/response/business_finance_response_model.dart';
import 'package:sakuku_desktop/models/business/response/business_profile_response_model.dart';
import 'package:sakuku_desktop/models/business/response/business_setting_response_model.dart';

import 'package:sakuku_desktop/models/business/response/business_setup_response.dart';

class BusinessController extends ChangeNotifier {
  final BusinessApiService _service = BusinessApiService();

  BusinessSetupResponse? _business;

  bool _isLoading = false;

  String? _errorMessage;

  BusinessSetupResponse? get business => _business;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  bool get hasBusiness => _business != null;

  Future<bool> loadBusiness() async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.getMyBusiness();

      if (result == null) {
        _errorMessage = "Gagal mengambil data business";

        _isLoading = false;
        notifyListeners();

        return false;
      }

      _business = result;

      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      _isLoading = false;
      notifyListeners();

      return false;
    }
  }

  Future<bool> updateProfile(
    BusinessProfileUpdate payload,
  ) async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.updateProfile(
        payload: payload,
      );

      if (result == null) {
        _errorMessage = "Gagal mengupdate business profile";

        _isLoading = false;
        notifyListeners();

        return false;
      }

      // Update hanya bagian profile,
      // finance dan setting tetap pakai data yang lama.
      if (_business != null) {
        _business = BusinessSetupResponse(
          profile: result,
          finance: _business!.finance,
          setting: _business!.setting,
        );
      }

      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      _isLoading = false;
      notifyListeners();

      return false;
    }
  }

  Future<bool> updateFinance(
    BusinessFinanceUpdate payload,
  ) async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.updateFinance(
        payload: payload,
      );

      if (result == null) {
        _errorMessage = "Gagal mengupdate financial information";

        _isLoading = false;
        notifyListeners();

        return false;
      }

      if (_business != null) {
        _business = BusinessSetupResponse(
          profile: _business!.profile,
          finance: result,
          setting: _business!.setting,
        );
      }

      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      _isLoading = false;
      notifyListeners();

      return false;
    }
  }

  Future<bool> updateSetting(
    BusinessSettingUpdate payload,
  ) async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.updateSetting(
        payload: payload,
      );

      if (result == null) {
        _errorMessage = "Gagal mengupdate business setting";

        _isLoading = false;
        notifyListeners();

        return false;
      }

      if (_business != null) {
        _business = BusinessSetupResponse(
          profile: _business!.profile,
          finance: _business!.finance,
          setting: result,
        );
      }

      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      _isLoading = false;
      notifyListeners();

      return false;
    }
  }

  void clearBusiness() {
    _business = null;
    _errorMessage = null;

    notifyListeners();
  }
}
