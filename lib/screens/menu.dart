import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cscorner_mobile/widgets/left_drawer.dart';
import 'package:cscorner_mobile/widgets/shop_card.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  final String npm = '2406414012';
  final String name = 'Putri Hamidah Riyanto';
  final String className = 'PBP C';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // warna latar belakang
        backgroundColor: Colors.white, // "putih beige" (putih bersih)
        elevation: 1.0, // Memberi bayangan tipis agar ada pemisah
        iconTheme: const IconThemeData(color: Colors.black),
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
              TextSpan(text: 'C', style: TextStyle(color: Colors.blue),),
              // "S"
              TextSpan(text: 'S', style: TextStyle(color: Colors.red),),
              // " Corner"
              TextSpan(text: ' Corner',),
            ],
          ),
        ),
      ),

      drawer: const LeftDrawer(),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InfoCard(title: 'NPM', content: npm),
                  InfoCard(title: 'Name', content: name),
                  InfoCard(title: 'Class', content: className),
                ],
              ),

              const SizedBox(height: 32.0),

              Text(
                'Latest Products',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30.0,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8.0),
              const Text(
                'Explore the latest football gear and merchandise',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 32.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: ShopButton(
                      name: "All Products",
                      icon: Icons.checklist,
                      color: Color.fromARGB(255, 10, 6, 244),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: ShopButton(
                      name: "My Products",
                      icon: Icons.inventory_2,
                      color: Color.fromARGB(255, 10, 6, 244),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: ShopButton(
                      name: "Create Product",
                      icon: Icons.add_shopping_cart,
                      color: Color.fromARGB(255, 10, 6, 244),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  // Kartu informasi yang menampilkan title dan content.

  final String title;  // Judul kartu.
  final String content;  // Isi kartu.

  const InfoCard({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      // Membuat kotak kartu dengan bayangan dibawahnya.
      elevation: 2.0,
      child: Container(
        // Mengatur ukuran dan jarak di dalam kartu.
        width: MediaQuery.of(context).size.width / 3.5, // menyesuaikan dengan lebar device yang digunakan.
        padding: const EdgeInsets.all(16.0),
        // Menyusun title dan content secara vertikal.
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Text(content),
          ],
        ),
      ),
    );
  }
}