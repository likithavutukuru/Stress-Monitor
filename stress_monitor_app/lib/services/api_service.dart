import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2:8000";

  // Signup
  static Future<Map<String, dynamic>> signup(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/signup'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }

  // Login
  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }
  // Update profile
  static Future<Map<String, dynamic>> updateProfile(
      int userId,
      int age,
      int gender,
      double height,
      double weight) async {

    final response = await http.post(
      Uri.parse('$baseUrl/update_profile'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "user_id": userId,
        "age": age,
        "gender": gender,
        "height": height,
        "weight": weight,
      }),
    );

    return jsonDecode(response.body);
  }

  // Get profile
  static Future<Map<String, dynamic>> getProfile(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/get_profile/$userId'),
    );

    return jsonDecode(response.body);
  }
  // Predict Stress
  static Future<Map<String, dynamic>> predict(int userId,
      double sleepHours,
      int sleepQuality,
      double screenTime,
      int physicalActivity,
      double workHours,
      int heartRate) async {

    final response = await http.post(
      Uri.parse('$baseUrl/predict_and_store'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "user_id": userId,
        "sleep_hours": sleepHours,
        "sleep_quality": sleepQuality,
        "screen_time": screenTime,
        "physical_activity": physicalActivity,
        "work_hours": workHours,
        "heart_rate": heartRate,
      }),
    );

    return jsonDecode(response.body);
  }

  static Future<List<dynamic>> getHistory(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/stress_history/$userId'),
    );

    return jsonDecode(response.body);
  }
  static Future<Map<String, dynamic>> getLatestStress(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/latest_stress/$userId'),
    );

    return jsonDecode(response.body);
  }
}