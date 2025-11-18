import 'package:flutter/material.dart';
import 'package:cscorner_mobile/screens/menu.dart';
import 'package:cscorner_mobile/screens/product_form.dart';
import 'package:cscorner_mobile/screens/login.dart';
import 'package:cscorner_mobile/screens/product_list.dart';
import 'package:cscorner_mobile/screens/my_product_list.dart';
import 'package:cscorner_mobile/providers/auth_provider.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';
import 'package:provider/provider.dart';

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final request = context.watch<CookieRequest>();
    final auth = context.watch<AuthProvider>();
    return Drawer(
      child: ListView(
        children: [
            DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    children: <TextSpan>[
                      TextSpan(text: 'C', style: TextStyle(color: Colors.blue),),
                      TextSpan(text: 'S', style: TextStyle(color: Colors.red),),
                      TextSpan(text: ' Corner',),
                    ],
                  ),
                ),
                Padding(padding: EdgeInsets.all(10)),
                Text(
                  "Your Football Gear Store",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          
          // Routing ke home
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => MyHomePage(),
                ),
              );
            },
          ),

          // Routing ke add product form
          ListTile(
            leading: const Icon(Icons.add_shopping_cart),
            title: const Text('Add Product'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductFormPage(),
                ),
              );
            },
          ),

          // All Products
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('All Products'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ProductListPage()),
              );
            },
          ),

          // My Products
          ListTile(
            leading: const Icon(Icons.inventory_2),
            title: const Text('My Products'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const MyProductListPage()),
              );
            },
          ),
          
          const Divider(),

          // Logout
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () async {
              final response = await request.logout("$baseUrl/auth/logout-flutter/");
              if (context.mounted) {
                if (response['status'] == 'success') {
                  context.read<AuthProvider>().logout();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Logout successful, ${response['username']}.")),
                  );
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Logout failed")),
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }
}