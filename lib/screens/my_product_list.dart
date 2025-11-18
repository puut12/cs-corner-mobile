import 'package:flutter/material.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';
import 'package:provider/provider.dart';
import 'package:cscorner_mobile/models/product.dart';
import 'package:cscorner_mobile/widgets/left_drawer.dart';
import 'package:cscorner_mobile/widgets/product_card.dart';
import 'package:cscorner_mobile/screens/login.dart';
import 'package:cscorner_mobile/providers/auth_provider.dart';

class MyProductListPage extends StatefulWidget {
  const MyProductListPage({super.key});

  @override
  State<MyProductListPage> createState() => _MyProductListPageState();
}

class _MyProductListPageState extends State<MyProductListPage> {
  Future<List<Product>> fetchMyProducts(CookieRequest request, int? userId) async {
    if (userId == null) {
      return [];
    }
    
    final response = await request.get('$baseUrl/json/');
    
    List<Product> allProducts = [];
    for (var d in response) {
      if (d != null) {
        allProducts.add(Product.fromJson(d));
      }
    }
    
    // filter di sisi Flutter
    List<Product> myProducts = allProducts.where((product) {
      return product.user == userId;
    }).toList();
    
    return myProducts;
  }

  @override
  Widget build(BuildContext context) {
    final request = context.watch<CookieRequest>();
    final auth = context.watch<AuthProvider>();
    final int? currentUserId = auth.userId;

    return Scaffold(
      appBar: AppBar(
        title: Text('${auth.username ?? 'My'} Products'),
      ),
      drawer: const LeftDrawer(),
      body: FutureBuilder(
        future: fetchMyProducts(request, currentUserId),
        builder: (context, AsyncSnapshot<List<Product>> snapshot) {
          if (!auth.isLoggedIn) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("You must be logged in to view your products"),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    child: const Text("Login Now!"),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginPage()),
                      );
                    },
                  )
                ],
              ),
            );
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('You have no products yet'),
            );
          } else {
            return GridView.builder(
              padding: const EdgeInsets.all(16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 0.75,
              ),
              itemCount: snapshot.data!.length,
              itemBuilder: (_, index) => ProductCard(
                product: snapshot.data![index],
              ),
            );
          }
        },
      ),
    );
  }
}