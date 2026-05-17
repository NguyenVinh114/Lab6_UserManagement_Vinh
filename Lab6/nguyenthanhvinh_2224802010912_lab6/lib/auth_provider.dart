import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthProvider extends ChangeNotifier {
  String? _token;
  List<String> _roles = [];
  
  
  final String _baseUrl = "http://10.0.2.2:5268/api/Account"; 

  String? get token => _token;
  bool get isAuthenticated => _token != null;
  bool get isAdmin => _roles.contains("Admin"); 

  Future<bool> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"username": username, "password": password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _token = data['token']; 
        _roles = List<String>.from(data['roles']);
        
        notifyListeners(); 
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("Lỗi kết nối API: $e");
      return false;
    }
  }

  void logout() {
    _token = null;
    _roles = [];
    notifyListeners();
  }
}