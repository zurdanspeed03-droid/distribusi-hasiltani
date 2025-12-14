import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://192.168.92.1:3000/api"; // Ganti sesuai IP PC/server

  /// LOGIN
  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      print("Mengirim login request: email=$email");

      final response = await http
          .post(
            Uri.parse("$baseUrl/auth/login"),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'email': email, 'password': password}),
          )
          .timeout(const Duration(seconds: 10));

      print("RESPONSE STATUS: ${response.statusCode}, BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is Map<String, dynamic>) return data;
        return {'message': 'Response bukan format JSON yang diharapkan'};
      } else if (response.statusCode == 400) {
        return {'message': 'Body request login kosong atau tidak valid'};
      } else {
        return {'message': 'Login gagal: ${response.statusCode}'};
      }
    } catch (e) {
      print("Error login: $e");
      return {'message': 'Terjadi error saat login: $e'};
    }
  }

  /// SIGNUP
  static Future<Map<String, dynamic>> signup(
      String nama, String email, String password, String role) async {
    try {
      print("Mengirim signup request: email=$email, role=$role");

      final response = await http
          .post(
            Uri.parse("$baseUrl/auth/signup"),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'nama': nama,
              'email': email,
              'password': password,
              'role': role,
            }),
          )
          .timeout(const Duration(seconds: 10));

      print("RESPONSE STATUS: ${response.statusCode}, BODY: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        if (data is Map<String, dynamic>) return data;
        return {'message': 'Response signup bukan format JSON yang diharapkan'};
      } else if (response.statusCode == 400) {
        return {'message': 'Body request signup kosong atau tidak valid'};
      } else {
        return {'message': 'Signup gagal: ${response.statusCode}'};
      }
    } catch (e) {
      print("Error signup: $e");
      return {'message': 'Terjadi error saat signup: $e'};
    }
  }
}
