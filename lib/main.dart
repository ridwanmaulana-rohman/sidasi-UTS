import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'controllers/auth_controller.dart';
import 'pages/login_page.dart';
import 'pages/register_pages.dart';
import 'pages/main_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  final authC = Get.put(AuthController());

  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: (authC.token != null && authC.token!.isNotEmpty)
          ? '/main'
          : '/login',
      getPages: [
        GetPage(name: '/login', page: () => LoginPage()),
        GetPage(name: '/register', page: () => RegisterPage()),
        GetPage(name: '/main', page: () => MainPage()),
      ],
    ),
  );
}
