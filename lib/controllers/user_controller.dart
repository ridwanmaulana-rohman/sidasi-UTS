import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import 'auth_controller.dart';

class UserController extends GetxController {
  final AuthController auth = Get.find<AuthController>();
  var users = <dynamic>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUsers(); 
  }

  Future<void> fetchUsers() async {
    isLoading.value = true;
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/users'),
        headers: auth.headers, 
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        users.value = body['data'];
      } else {
        Get.snackbar(
          'Gagal',
          'Gagal mengambil data user (${response.statusCode})',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Koneksi ke server bermasalah');
    } finally {
      isLoading.value = false;
    }
  }
}
