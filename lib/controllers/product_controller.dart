import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import 'auth_controller.dart';

class ProductController extends GetxController {
  final AuthController auth = Get.find<AuthController>();
  var products = <dynamic>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts(); // Otomatis ambil data produk saat controller dipanggil
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/products'),
        headers: auth.headers,
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        products.value = body['data'];
      } else {
        Get.snackbar(
          'Gagal',
          'Gagal mengambil data produk (${response.statusCode})',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Koneksi ke server bermasalah');
    } finally {
      isLoading.value = false;
    }
  }
}
