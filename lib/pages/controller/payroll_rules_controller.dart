import 'package:flutter/foundation.dart';
import 'package:sakuku_desktop/api/pipe_api.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_rules.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_rules_create.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_rules_update.dart';

class PayrollRulesController extends ChangeNotifier {
  final PayrollRulesApiService _service = PayrollRulesApiService();

  PayrollRulesModel? _rules;

  bool _isLoading = false;
  bool _isSaving = false;
  String? _error;

  PayrollRulesModel? get rules => _rules;

  bool get isLoading => _isLoading;

  bool get isSaving => _isSaving;

  String? get error => _error;

  bool get hasRules => _rules != null;

  Future<void> loadRules() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _service.getPayrollRules();

      _rules = result;
    } catch (e) {
      _error = e.toString();
      _rules = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createRules({
    required bool attendanceDeductionEnabled,
    required String attendanceDeductionType,
    required double attendanceDeductionAmount,
    required int workingDaysPerMonth,
  }) async {
    _isSaving = true;
    _error = null;
    notifyListeners();

    try {
      final payload = PayrollRulesCreate(
        attendanceDeductionEnabled: attendanceDeductionEnabled,
        attendanceDeductionType: attendanceDeductionType,
        attendanceDeductionAmount: attendanceDeductionAmount,
        workingDaysPerMonth: workingDaysPerMonth,
      );

      final result = await _service.createPayrollRules(
        payload: payload,
      );

      if (result == null) {
        _error = "Failed to create payroll rules";
        return false;
      }

      _rules = result;

      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  Future<bool> updateRules({
    required int rulesId,
    bool? attendanceDeductionEnabled,
    String? attendanceDeductionType,
    double? attendanceDeductionAmount,
    int? workingDaysPerMonth,
  }) async {
    _isSaving = true;
    _error = null;
    notifyListeners();

    try {
      final payload = PayrollRulesUpdate(
        attendanceDeductionEnabled: attendanceDeductionEnabled,
        attendanceDeductionType: attendanceDeductionType,
        attendanceDeductionAmount: attendanceDeductionAmount,
        workingDaysPerMonth: workingDaysPerMonth,
      );

      final result = await _service.updatePayrollRules(
        payload: payload,
      );

      if (result == null) {
        _error = "Failed to update payroll rules";
        return false;
      }

      _rules = result;

      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clear() {
    _rules = null;
    _error = null;
    notifyListeners();
  }
}
