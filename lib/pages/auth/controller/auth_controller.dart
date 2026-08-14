import 'package:flutter/material.dart';
import 'package:sakuku_desktop/api/pipe_api.dart';
import 'package:sakuku_desktop/pages/auth/models/user_model.dart';

class AuthController extends ChangeNotifier {
  // final FakeAuthService _service = FakeAuthService();
  final AuthApiService _service = AuthApiService();
  String? accessToken;

  UserModel? currentUser;

  bool _isLoggedIn = false;
  bool _isLoading = false;
  bool hasBusiness = false;

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;

  Future<void> checkSession() async {
    _isLoading = true;

    final user = await _service.checkSession();

    print("STORED TOKEN: $user");

    currentUser = user;
    _isLoggedIn = user != null;
    hasBusiness = user?.businessId != null;

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    final result = await _service.login(
      email: email,
      password: password,
    );

    _isLoading = false;

    if (result == null) {
      notifyListeners();
      return false;
    }

    accessToken = result.accessToken;

    currentUser = result.user;
    _isLoggedIn = true;
    hasBusiness = result.user.businessId != null;

    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    await _service.logout();

    currentUser = null;
    _isLoggedIn = false;
    hasBusiness = false;

    notifyListeners();
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    final user = await _service.register(
      name: name,
      email: email,
      password: password,
    );

    _isLoading = false;

    if (user == null) {
      notifyListeners();
      return false;
    }

    // Register berhasil, tapi BELUM login.
    _isLoggedIn = false;
    currentUser = null;
    hasBusiness = false;

    notifyListeners();

    return true;
  }

  void compalteBusinessSetup() {
    hasBusiness = true;
    notifyListeners();
  }

  Future<void> refreshCurrentUser() async {
    final user = await _service.checkSession();

    if (user == null) {
      return;
    }

    currentUser = user;
    hasBusiness = user.businessId != null;

    notifyListeners();
  }
}
