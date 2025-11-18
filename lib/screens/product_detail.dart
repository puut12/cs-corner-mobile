import 'package:flutter/material.dart';
import 'package:cscorner_mobile/models/product.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  String _getCategoryDisplayName(String category) {
    switch (category) {
      case 'jersey': return 'Baju Jersey';
      case 'sepatu': return 'Sepatu Bola';
      case 'jaket': return 'Jaket';
      case 'poster': return 'Poster';
      case 'figur': return 'Figur Pemain';
      default: return category[0].toUpperCase() + category.substring(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.name, 
          style: const TextStyle(fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // gambar
            if (product.thumbnail != null && product.thumbnail!.isNotEmpty)
              Image.network(
                product.thumbnail!,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (ctx, err, stack) => Container(
                  height: 300,
                  color: Colors.grey[200],
                  child: const Center(child: Icon(Icons.broken_image, size: 60, color: Colors.grey)),
                ),
              )
            else
              Container(
                height: 300,
                color: Colors.grey[200],
                child: const Center(child: Icon(Icons.image_not_supported, size: 60, color: Colors.grey)),
              ),

            // produk
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // tags
                  Row(
                    children: [
                      Chip(
                        label: Text(_getCategoryDisplayName(product.category)),
                        backgroundColor: Colors.blue[50],
                        labelStyle: TextStyle(color: Colors.blue[800], fontSize: 12),
                        visualDensity: VisualDensity.compact,
                      ),
                      const SizedBox(width: 8),
                      if (product.isFeatured)
                        Chip(
                          label: const Text("Featured"),
                          backgroundColor: Colors.amber[50],
                          labelStyle: TextStyle(color: Color.fromARGB(255, 110, 68, 4), fontSize: 12),
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // nama produk & views
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Row(
                        children: [
                          const SizedBox(width: 4),
                          Text("Views: ${product.itemsViews}", style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // harga
                  Text(
                    "Rp${product.price}",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const Divider(height: 32, thickness: 1),

                  // deskripsi
                  const Text(
                    "Product Description",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87),
                  ),
                  const SizedBox(height: 24),

                  // akun
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Seller", style: TextStyle(fontSize: 12, color: Colors.grey)),
                            Text(
                              product.userUsername ?? "Anonymous",
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}