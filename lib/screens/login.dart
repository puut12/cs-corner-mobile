import 'package:flutter/material.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';
import 'package:provider/provider.dart';
import 'package:cscorner_mobile/screens/menu.dart';
import 'package:cscorner_mobile/screens/register.dart';
import 'package:cscorner_mobile/providers/auth_provider.dart';
import 'dart:convert';

const String baseUrl = "https://putri-hamidah-cscorner.pbp.cs.ui.ac.id/";
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;


  @override
  Widget build(BuildContext context) {
    final request = context.watch<CookieRequest>();
    final auth = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Sign In', style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold,),),
                  const Text('Welcome back to CS Corner', style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.normal, color: Colors.black54,),),
                  const SizedBox(height: 30.0),
                  TextField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12.0)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  TextField(
                    controller: _passwordController,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12.0)),
                      ),
                    ),
                    obscureText: true,
                  ),
                  const SizedBox(height: 24.0),
                  ElevatedButton(
                    onPressed: _isLoading ? null : () async { 
                      setState(() {
                        _isLoading = true; 
                      });

                      String username = _usernameController.text;
                      String password = _passwordController.text;

                      try {
                        final response = await request.postJson(
                          "$baseUrl/auth/login-flutter/",
                          jsonEncode({
                            'username': username,
                            'password': password,
                          }),
                        );
                        
                        if (context.mounted) {
                          if (response['status'] == 'success') { 
                            String uname = response['username'];
                            int userId = response['user_id'];
                            auth.login(uname, userId);

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => MyHomePage()),
                            );
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(content: Text("Login successfull! Welcome, $uname.")),
                              );
                          } else {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Login failed'),
                                content: Text(response['message'] ?? 'An error occurred"'),
                                actions: [TextButton(child: const Text('OK'), onPressed: () => Navigator.pop(context))],
                              ),
                            );
                          }
                        }
                      } catch (e) {
                        if (context.mounted) {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Login Error'),
                              content: Text("Unable to connect to the server or an error occurred: $e"),
                              actions: [TextButton(child: const Text('OK'), onPressed: () => Navigator.pop(context))],
                            ),
                          );
                        }
                      } finally {
                        setState(() {
                          _isLoading = false;
                        });
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: _isLoading 
                        ? const CircularProgressIndicator(color: Colors.white) 
                        : const Text('Login'),
                  ),
                  const SizedBox(height: 24.0),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterPage(),
                        ),
                      );
                    },
                    child: Text(
                      "Don't have an account? Register Now",
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}