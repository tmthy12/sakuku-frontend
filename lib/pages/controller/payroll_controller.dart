import 'package:flutter/foundation.dart';
import 'package:sakuku_desktop/api/pipe_api.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_create.dart';
import 'package:sakuku_desktop/models/business/payroll/payroll_update.dart';

class PayrollController extends ChangeNotifier {
  final PayrollApiService _service = PayrollApiService();

  List<Payroll> _payrolls = [];

  bool _isLoading = false;
  bool _isSubmitting = false;

  String? _errorMessage;

  String? _createErrorMessage;

  String? get createErrorMessage => _createErrorMessage;

  List<Payroll> get payrolls => _payrolls;
  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;

  Future<void> loadAllPayroll() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _service.getAllPayroll();

      if (result == null) {
        _errorMessage = "Failed to load payroll";
        _payrolls = [];
      } else {
        _payrolls = result;
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadEmployeePayroll({
    required int employeeId,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _service.getEmployeePayroll(
        employeeId: employeeId,
      );

      if (result == null) {
        _errorMessage = "Failed to load payroll";
        _payrolls = [];
      } else {
        _payrolls = result;
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createPayroll({
    required int employeeId,
    required PayrollCreate payload,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;
    _createErrorMessage = null;

    notifyListeners();

    try {
      final result = await _service.createPayroll(
        employeeId: employeeId,
        payload: payload,
      );

      if (result == null) {
        _errorMessage = "Failed to create payroll";
        return false;
      }

      _payrolls = [
        ..._payrolls,
        result,
      ];

      return true;
    } catch (e) {
      if (e.toString().contains(
            "Payroll already exists for this employee and period",
          )) {
        _createErrorMessage = "Payroll untuk periode tersebut sudah dibuat.";
      } else {
        _createErrorMessage = "Terjadi kesalahan saat membuat payroll.";
      }
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<bool> updatePayroll({
    required int payrollId,
    required PayrollUpdate payload,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _service.updatePayroll(
        payrollId: payrollId,
        payload: payload,
      );

      if (result == null) {
        _errorMessage = "Failed to update payroll";
        return false;
      }

      final index = _payrolls.indexWhere(
        (payroll) => payroll.id == payrollId,
      );

      if (index != -1) {
        final updated = List<Payroll>.from(_payrolls);
        updated[index] = result;
        _payrolls = updated;
      }

      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<bool> deletePayroll({
    required int payrollId,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final success = await _service.deletePayroll(
        payrollId: payrollId,
      );

      if (!success) {
        _errorMessage = "Failed to delete payroll";
        return false;
      }

      _payrolls = _payrolls
          .where(
            (payroll) => payroll.id != payrollId,
          )
          .toList();

      return true;
    } catch (e) {
      if (e.toString().contains("PAYROLL_CONFLICT")) {
        _errorMessage = "Paid payroll cannot be deleted.";
      } else {
        _errorMessage = "Failed to delete payroll.";
      }

      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<Payroll?> markAsPaid({
    required int payrollId,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _service.markAsPaid(
        payrollId: payrollId,
      );

      if (result == null) {
        _errorMessage = "Failed to mark payroll as paid.";
        return null;
      }

      final index = _payrolls.indexWhere(
        (payroll) => payroll.id == payrollId,
      );

      if (index != -1) {
        final updated = [
          ..._payrolls
        ];
        updated[index] = result;
        _payrolls = updated;
      }

      return result;
    } catch (e) {
      if (e.toString().contains("PAYROLL_ALREADY_PAID")) {
        _errorMessage = "Payroll sudah dibayar.";
      } else {
        _errorMessage = "Terjadi kesalahan saat memproses pembayaran.";
      }

      return null;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearPayrolls() {
    _payrolls = [];
    notifyListeners();
  }

  void clearCreateError() {
    _createErrorMessage = null;
    notifyListeners();
  }
}
