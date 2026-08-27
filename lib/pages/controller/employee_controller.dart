import 'package:flutter/foundation.dart';
import 'package:sakuku_desktop/api/pipe_api.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee_create.dart';
import 'package:sakuku_desktop/models/business/emeployee/employee_update.dart';

class EmployeeController extends ChangeNotifier {
  final EmployeeApiService _service = EmployeeApiService();

  List<EmployeeModel> _employees = [];

  bool _isLoading = false;
  bool _isSubmitting = false;

  String? _errorMessage;

  List<EmployeeModel> get employees => _employees;

  bool get isLoading => _isLoading;

  bool get isSubmitting => _isSubmitting;

  String? get errorMessage => _errorMessage;

  bool get hasEmployees => _employees.isNotEmpty;

  Future<bool> loadEmployees() async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.getAllEmployees();

      if (result == null) {
        _errorMessage = "Gagal mengambil data employee";

        _isLoading = false;
        notifyListeners();

        return false;
      }

      _employees = result;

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

  Future<bool> addEmployee({
    required EmployeeCreate payload,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.createEmployee(
        payload: payload,
      );

      if (result == null) {
        _errorMessage = "Gagal menambahkan employee";

        _isSubmitting = false;
        notifyListeners();

        return false;
      }

      _employees.add(result);

      _isSubmitting = false;
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      _isSubmitting = false;
      notifyListeners();

      return false;
    }
  }

  Future<bool> updateEmployee({
    required int employeeId,
    required EmployeeUpdate payload,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.updateEmployee(
        employeeId: employeeId,
        payload: payload,
      );

      if (result == null) {
        _errorMessage = "Gagal memperbarui employee";

        _isSubmitting = false;
        notifyListeners();

        return false;
      }

      final index = _employees.indexWhere(
        (employee) => employee.id == employeeId,
      );

      if (index != -1) {
        _employees[index] = result;
      }

      _isSubmitting = false;
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      _isSubmitting = false;
      notifyListeners();

      return false;
    }
  }

  Future<bool> deleteEmployee({
    required int employeeId,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final success = await _service.deleteEmployee(
        employeeId: employeeId,
      );

      if (!success) {
        _errorMessage = "Gagal menghapus employee";

        _isSubmitting = false;
        notifyListeners();

        return false;
      }

      _employees.removeWhere(
        (employee) => employee.id == employeeId,
      );

      _isSubmitting = false;
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      _isSubmitting = false;
      notifyListeners();

      return false;
    }
  }

  void clearEmployees() {
    _employees = [];
    _errorMessage = null;

    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;

    notifyListeners();
  }
}
