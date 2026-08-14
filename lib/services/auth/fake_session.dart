import 'package:sakuku_desktop/pages/auth/models/user_model.dart';

class FakeSessionService {
  static UserModel? _currentUser;

  Future<void> saveUser(UserModel user) async {
    _currentUser = user;
  }

  Future<UserModel?> getUser() async {
    return _currentUser;
  }

  Future<void> clear() async {
    _currentUser = null;
  }

  Future<bool> hasSession() async {
    return _currentUser != null;
  }
}
