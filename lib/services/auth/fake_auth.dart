import 'dart:async';

import 'package:sakuku_desktop/pages/auth/models/user_model.dart';
import 'package:sakuku_desktop/services/auth/fake_session.dart';

class LoginResult {
  final bool success;
  final bool hasBusiness;
  final String? message;

  const LoginResult({
    required this.success,
    required this.hasBusiness,
    this.message,
  });
}

class FakeAuthService {
  final FakeSessionService _session = FakeSessionService();
  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (email != "tit@gmail.com" || password != "123456") {
      return null;
    }

    final user = const UserModel(
      id: 1,
      name: "Tit",
      email: "tit@gmail.com",
      role: UserRole.owner,
      businessId: 1,
    );

    await _session.saveUser(user);

    return user;
  }

  Future<UserModel?> checkSession() async {
    await Future.delayed(const Duration(milliseconds: 400));

    // nanti baca local storage
    return await _session.getUser();
  }

  Future<void> logout() async {
    await _session.clear();
    await Future.delayed(const Duration(milliseconds: 300));

    // nanti hapus token
  }

  Future<UserModel?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(
      const Duration(milliseconds: 800),
    );

    // fake validation

    final user = UserModel(
      id: 2,
      name: name,
      email: email,
      role: UserRole.owner,
      businessId: null,
    );

    await _session.saveUser(user);

    return user;
  }
}
