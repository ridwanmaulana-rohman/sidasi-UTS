import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import 'dart:convert';

class LoginController extends GetxController {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  final stor = GetStorage();

  void login() async {
    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {'Accept': 'application/json'},
        body: {
          "email": emailController.text,
          "password": passwordController.text,
        },
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        
        String token =
            responseBody['token'] ??
            responseBody['access_token'] ??
            responseBody['data']?['token'] ??
            responseBody['data']?['access_token'] ??
            '';

        stor.write('token', token);

        Map<String, dynamic>? user;

        if (responseBody['data'] != null &&
            responseBody['data']['user'] != null) {
          user = responseBody['data']['user'];
        } else if (responseBody['user'] != null) {
          user = responseBody['user'];
        } else if (responseBody['data'] != null) {
          user = responseBody['data'];
        }

        if (user != null) {
          stor.write('name', user['name'] ?? '');
          stor.write('email', user['email'] ?? '');
        }

        Get.snackbar(
          "Success",
          "Selamat Datang",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.offAllNamed('/main');
      } else {
        Get.snackbar(
          "Error",
          "Login Gagal: ${responseBody['message'] ?? 'Email atau password salah'}",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('DEBUG ERROR: $e');
      Get.snackbar(
        "Error",
        "Terjadi kesalahan: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
