import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // warna latar belakang
        backgroundColor: Colors.white, // "putih beige" (putih bersih)
        elevation: 1.0, // Memberi bayangan tipis agar ada pemisah

        // ikon status bar jadi hitam
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.dark,
        ),
        
        title: RichText(
          text: const TextSpan(
            // style untuk " Corner"
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 22, 
            ),
            children: <TextSpan>[
              // "C"
              TextSpan(
                text: 'C',
                style: TextStyle(color: Colors.blue),
              ),
              // "S"
              TextSpan(
                text: 'S',
                style: TextStyle(color: Colors.red),
              ),
              // " Corner"
              TextSpan(
                text: ' Corner',
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            // di tengah secara horizontal
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Expanded agar lebarnya sama
              Expanded(
                child: ShopButton(
                  name: "All Products",
                  icon: Icons.checklist,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(width: 16.0),

              Expanded(
                child: ShopButton(
                  name: "My Products",
                  icon: Icons.inventory_2,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 16.0),

              Expanded(
                child: ShopButton(
                  name: "Create Product",
                  icon: Icons.add_shopping_cart,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
      onPressed: () {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text("Kamu telah menekan tombol $name"),
            ),
          );
      },
    );
  }
}