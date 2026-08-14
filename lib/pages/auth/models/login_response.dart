import 'package:sakuku_desktop/pages/auth/models/user_model.dart';

class LoginResponse {
  final String accessToken;
  final String tokenType;
  final UserModel user;

  const LoginResponse({
    required this.accessToken,
    required this.tokenType,
    required this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json["access_token"],
      tokenType: json["token_type"],
      user: UserModel.fromJson(json["user"]),
    );
  }
}
