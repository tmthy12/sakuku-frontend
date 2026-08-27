import 'package:dio/dio.dart';
import 'package:sakuku_desktop/services/auth/auth_session_storage.dart';

class ApiClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: "http://localhost:8000",
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    ),
  );

  static final AuthSessionStorage _session = AuthSessionStorage();

  static void init() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _session.getToken();

          print("🔑 API TOKEN: ${token != null ? "ADA" : "NULL"}");
          print("➡️ ${options.method} ${options.path}");

          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }

          handler.next(options);
        },
      ),
    );
  }
}
