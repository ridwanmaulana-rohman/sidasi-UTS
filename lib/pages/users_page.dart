import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/user_controller.dart';

class UsersPage extends StatelessWidget {
  UsersPage({super.key});

  final UserController userC = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (userC.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (userC.users.isEmpty) {
        return const Center(child: Text('Belum ada data user'));
      }

      return RefreshIndicator(
        onRefresh: () => userC.fetchUsers(),
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: userC.users.length,
          itemBuilder: (context, index) {
            final user = userC.users[index];
            return Card(
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text(
                  user['name'] ?? '-',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(user['email'] ?? '-'),
                trailing: Chip(
                  label: Text((user['role'] ?? 'user').toString()),
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
