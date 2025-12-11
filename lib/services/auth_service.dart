import 'dart:convert';
import 'package:flutter_application_1/dto/auth_dto.dart';
import 'package:http/http.dart' as http;

class AuthService {
  final String baseUrl = "http://192.168.8.160:2000/api/auth";

  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/login');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json', // tell server we're sending JSON
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }), // encode the Dart map as JSON string
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      String errorMessage = jsonDecode(response.body)['message'] ?? 'to loginnable ';
      throw Exception('Failed to login: $errorMessage');
    }
  }
  Future<Map<String, dynamic>> register(RegisterDTO registerData) async {
    final url = Uri.parse('$baseUrl/register');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json', // tell server we're sending JSON
      },
      body: jsonEncode(registerData), // encode the Dart map as JSON string
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      String errorMessage = jsonDecode(response.body)['message'] ?? 'Registration failed';
      throw Exception('Failed to Register: $errorMessage');
    }
  }
}
