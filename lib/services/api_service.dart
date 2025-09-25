import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

const String _baseUrl = "http://65.0.204.254:4000";

class SignInApiService {

  /// **Signup Request**
  static Future<String?> signupUser({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    const String apiUrl = '$_baseUrl/api/user/register';

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
          "phone": phone
        }),
      );
      print(response.statusCode);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        String token = responseData['token'];

        // Store Token Locally
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString("auth_token", token);

        return token; // Return the token
      } else {
        throw Exception(jsonDecode(response.body)['message'] ?? "Signup failed");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  /// **Get Stored Token**
  static Future<String?> getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString("auth_token");
  }

  /// **Logout (Clear Token)**
  static Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("auth_token");
  }
}

class LogInApiService {
  static const String loginUrl = 'http://65.0.204.254:4000/api/user/login';

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(loginUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        if (data.containsKey('token')) {
          await _saveToken(data['token']);  // Save token locally
        }
        return data;
      } else {
        return {'error': 'Invalid credentials'};
      }
    } catch (e) {
      return {'error': 'Something went wrong'};
    }
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');  // Clear token on logout
  }
}


