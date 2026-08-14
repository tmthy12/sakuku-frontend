import 'package:flutter/material.dart';
import 'package:sakuku_desktop/api/pipe_api.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_create.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_response.dart';
import 'package:sakuku_desktop/models/business/expense/business_expense_update.dart';

class BusinessExpenseController extends ChangeNotifier {
  final BusinessApiService _service = BusinessApiService();

  List<BusinessExpenseResponse> _expenses = [];

  bool _isLoading = false;
  bool _isSubmitting = false;

  String? _errorMessage;

  List<BusinessExpenseResponse> get expenses => _expenses;

  bool get isLoading => _isLoading;

  bool get isSubmitting => _isSubmitting;

  String? get errorMessage => _errorMessage;

  // =========================
  // GET ALL EXPENSES
  // =========================

  Future<bool> loadExpenses() async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.getExpenses();

      _expenses = result;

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

  // =========================
  // CREATE EXPENSE
  // =========================

  Future<bool> addExpense({
    required BusinessExpenseCreate payload,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.createExpense(
        payload: payload,
      );

      if (result == null) {
        _errorMessage = "Gagal menambahkan expense";

        _isSubmitting = false;
        notifyListeners();

        return false;
      }

      _expenses.add(result);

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

  // =========================
  // UPDATE EXPENSE
  // =========================

  Future<bool> updateExpense({
    required int expenseId,
    required BusinessExpenseUpdate payload,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final result = await _service.updateExpense(
        expenseId: expenseId,
        payload: payload,
      );

      if (result == null) {
        _errorMessage = "Gagal memperbarui expense";

        _isSubmitting = false;
        notifyListeners();

        return false;
      }

      final index = _expenses.indexWhere(
        (expense) => expense.id == expenseId,
      );

      if (index != -1) {
        _expenses[index] = result;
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

  // =========================
  // DELETE EXPENSE
  // =========================

  Future<bool> deleteExpense({
    required int expenseId,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final success = await _service.deleteExpense(
        expenseId: expenseId,
      );

      if (!success) {
        _errorMessage = "Gagal menghapus expense";

        _isSubmitting = false;
        notifyListeners();

        return false;
      }

      _expenses.removeWhere(
        (expense) => expense.id == expenseId,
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

  // =========================
  // CLEAR
  // =========================

  void clearExpenses() {
    _expenses = [];
    _errorMessage = null;

    notifyListeners();
  }
}
