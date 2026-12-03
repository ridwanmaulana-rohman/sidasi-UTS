import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uts7/config/api_config.dart';

import '../controllers/product_controller.dart';

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

  final ProductController productC = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (productC.isLoading.value && productC.products.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      return RefreshIndicator(
        onRefresh: () => productC.fetchProducts(),
        child: productC.products.isEmpty
            ? ListView(
                children: const [
                  SizedBox(height: 200),
                  Center(child: Text('Belum ada data produk.')),
                ],
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: productC.products.length,
                itemBuilder: (context, index) {
                  final item = productC.products[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child:
                            (item['image'] != null &&
                                item['image'].toString().isNotEmpty)
                            ? Image.network(
                                '${ApiConfig.storageUrl}/${item['image']}',
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.broken_image, size: 40),
                              )
                            : Container(
                                width: 60,
                                height: 60,
                                color: Colors.grey[200],
                                child: const Icon(Icons.inventory_2),
                              ),
                      ),
                      title: Text(
                        item['name'] ?? '-',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text('Rp ${item['price']} • Stok: ${item['stock']}'),
                          if (item['description'] != null &&
                              item['description'].toString().isNotEmpty)
                            Text(
                              item['description'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      );
    });
  }
}
