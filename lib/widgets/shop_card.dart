import 'package:cscorner_mobile/screens/my_product_list.dart';
import 'package:cscorner_mobile/screens/product_list.dart';
import 'package:flutter/material.dart';
import 'package:cscorner_mobile/screens/product_form.dart';

class ShopButton extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color color;

  const ShopButton({
    super.key,
    required this.name,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Icon(
        icon,
        color: Colors.white,
      ),
      label: Text(
        name,
        style: const TextStyle(color: Colors.white),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
      onPressed: () async {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text("Kamu telah menekan tombol $name"),
            ),
          );

        if (name == "Create Product") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ProductFormPage(),
            ),
          );
        }
        else if (name == "All Products") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProductListPage()),
          );
        } 
        else if (name == "My Products") {
           Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MyProductListPage()),
          );
        }
      },
    );
  }
}