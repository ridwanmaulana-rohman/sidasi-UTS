

import 'package:flutter/material.dart';
import 'package:get/get.dart' as getx;
import 'package:http/http.dart' as http;

import 'dart:convert';

class RegisterController extends getx.GetxController {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();

  void register() async {
    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/register'),
        body: {
          "name": nameController.text,
          "email": emailController.text,
          "password": passwordController.text,
          "password_confirmation": confirmPasswordController.text,
        },
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        getx.Get.snackbar(
          "Success",
          responseBody['message'] ?? "Registrasi Berhasil",
          snackPosition: getx.SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        nameController.clear();
        emailController.clear();
        passwordController.clear();
        confirmPasswordController.clear();

        getx.Get.offAllNamed('/login');
      } else {
        getx.Get.snackbar(
          "Error",
          "Registrasi Gagal, " + responseBody['message'],
          snackPosition: getx.SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      getx.Get.snackbar(
        "Error $e",
        "An error occurred",
        snackPosition: getx.SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
