import 'package:dio/dio.dart';
import '../models/login_models.dart';

class AuthService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      headers: {"Content-Type": "application/json"},
    ),
  );

  Future<LoginModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        "/auth/login",
        data: {"username": email, "password": password},
      );

      if (response.statusCode == 200) {
        return LoginModel.fromJson(response.data);
      } else {
        throw Exception("Login failed");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}
