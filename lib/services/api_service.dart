import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class ApiService {
  final String baseUrl = 'http://localhost:8000/api';
  String? token;

  void setToken(String t) => token = t;

  Future<Map<String, dynamic>> identify(String email) async {
    final res = await http.post(
      Uri.parse('http://localhost:8000/api/auth/identify'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );

    if (res.statusCode >= 200 && res.statusCode < 300) {
      print("Response body: ${res.body}");
      return jsonDecode(res.body);
    } else {
      throw Exception("Identify failed: ${res.body}");
    }
  }

  Future<List<dynamic>> getPhases() async {
    final res = await http.get(Uri.parse('$baseUrl/phases'));
    return _decodeList(res);
  }

  Future<List<dynamic>> getThemes(int phaseId) async {
    final res = await http.get(Uri.parse('$baseUrl/phases/$phaseId/themes'));
    return _decodeList(res);
  }

  Future<List<dynamic>> getQuestions(int themeId) async {
    if (token == null) throw Exception("Token not set");
    final res = await http.get(
      Uri.parse('$baseUrl/themes/$themeId/questions'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return _decodeList(res);
  }

  Future<Map<String, dynamic>> submitAnswers(
    int themeId,
    List<Map<String, dynamic>> answers,
  ) async {
    final res = await http.post(
      Uri.parse('$baseUrl/themes/$themeId/submit'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'answers': answers}),
    );

    return _decodeMap(res);
  }

  Future<Map<String, dynamic>> getStats() async {
    final res = await http.get(
      Uri.parse('$baseUrl/me/stats'),
      headers: {'Authorization': 'Bearer $token'},
    );

    return _decodeMap(res);
  }

  // Helpers
  List<dynamic> _decodeList(http.Response res) {
    print("Status code: ${res.statusCode}");
    print("Body: ${res.body}");
    if (res.statusCode >= 200 && res.statusCode < 300) {
      final decoded = jsonDecode(res.body);
      if (decoded is List) return decoded;
      if (decoded is Map && decoded['data'] is List) return decoded['data'];
      throw Exception("Unexpected JSON format: ${res.body}");
    } else {
      throw Exception("Request failed: ${res.body}");
    }
  }


  Map<String, dynamic> _decodeMap(http.Response res) {
    if (res.statusCode >= 200 && res.statusCode < 300) {
      return jsonDecode(res.body) as Map<String, dynamic>;
    } else {
      throw Exception("Request failed: ${res.body}");
    }
  }


  Future<void> resetAnswers() async {}
}
