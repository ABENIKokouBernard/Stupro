import 'package:flutter/material.dart';
import '../services/api_service.dart';

class UserProvider with ChangeNotifier {
  String? token;
  String? name;
  final ApiService api = ApiService();

  Future<bool> login(String email) async {
    final data = await api.identify(email);
    if (data['status'] == 'ok') {
      token = data['token'];
      name = data['user']['name'];
      api.setToken(token!);
      notifyListeners();
      return true;
    }
    return false;
  }
}
