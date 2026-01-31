import 'dart:convert';
import 'package:edutech/Student/View/StudentDashboard.dart';
import 'package:edutech/url.dart';
import 'package:edutech/Student/Model/User.dart';
import 'package:edutech/core/User_data.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginController {
  final formKey = GlobalKey<FormState>();

  final TextEditingController usernameCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;

  Future<void> saveUserSession(String token, Map<String, dynamic> info) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", token);
    await prefs.setString("user_info", jsonEncode(info));
  }

  Future<bool> login(BuildContext context) async {
    if (!formKey.currentState!.validate()) return false;

    isLoading = true;

    try {
      final response = await http.post(
        Uri.parse("${studenturl}login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": usernameCtrl.text.trim(),
          "password": passwordCtrl.text.trim(),
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == true) {
        UserData.user = UserModel.fromJson(data['info']);
        UserData.token = data['token'];
        await saveUserSession(data['token'], data['info']);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => StudentDashboard()),
        );
        return true;
      } else {
        _showError(context, data["message"] ?? "Invalid credentials");
        return false;
      }
    } catch (e) {
      _showError(context, "Server error");
      return false;
    } finally {
      isLoading = false;
    }
  }

  void togglePassword() {
    obscurePassword = !obscurePassword;
  }

  void dispose() {
    usernameCtrl.dispose();
    passwordCtrl.dispose();
  }

  void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
