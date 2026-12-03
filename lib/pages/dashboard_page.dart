import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/nav_controller.dart';
import 'products_page.dart';
import 'profile_page.dart';
import 'users_page.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final NavController navC = Get.put(NavController());
  final AuthController authC = Get.find<AuthController>();

  final List<String> titles = [
    'Dashboard',
    'Data User',
    'Daftar Produk',
    'Profil Saya',
  ];
  final List<Widget> pages = [
    const _DashboardContent(),
    UsersPage(),
    ProductPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(title: Text(titles[navC.currentIndex.value])),
        body: IndexedStack(index: navC.currentIndex.value, children: pages),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navC.currentIndex.value,
          backgroundColor: Theme.of(context).colorScheme.primary,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black.withOpacity(0.5),
          showSelectedLabels: true,
          showUnselectedLabels: true,
          onTap: (index) {
            navC.changeTab(index);
            if (index == 3) {
              authC.fetchProfile();
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Users'),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag),
              label: 'Produk',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
