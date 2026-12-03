import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class AuthController extends GetxController {
  final box = GetStorage();
  var isLoading = false.obs;
  var profile = <String, dynamic>{}.obs;

  String? get token => box.read('token');

  Map<String, String> get headers => {
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
  };

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    try {
      final res = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/login'),
        headers: {'Accept': 'application/json'},
        body: {'email': email, 'password': password},
      );
      final data = jsonDecode(res.body);

      if (res.statusCode == 200 && data['status'] == true) {
        box.write('token', data['token']);
        profile.value = data['user'];
        Get.offAllNamed('/main');
      } else {
        Get.snackbar(
          'Login Gagal',
          data['message'] ?? 'Periksa email & password',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Tidak dapat terhubung ke server');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register(String name, String email, String password) async {
    isLoading.value = true;
    try {
      final res = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/register'),
        headers: {'Accept': 'application/json'},
        body: {'name': name, 'email': email, 'password': password},
      );
      final data = jsonDecode(res.body);

      if (res.statusCode == 201 && data['status'] == true) {
        box.write('token', data['token']);
        profile.value = data['user'];
        Get.offAllNamed('/main');
      } else {
        Get.snackbar('Register Gagal', data['message'] ?? 'Data tidak valid');
      }
    } catch (e) {
      Get.snackbar('Error', 'Tidak dapat terhubung ke server');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchProfile() async {
    isLoading.value = true;
    try {
      final res = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/profile'),
        headers: headers,
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        profile.value = data['user'];
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await http.post(Uri.parse('${ApiConfig.baseUrl}/logout'), headers: headers);
    box.remove('token');
    profile.clear();
    Get.offAllNamed('/login');
  }
}
