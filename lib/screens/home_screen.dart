
import 'package:flutter/material.dart';
import '../auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.signOut();
              // GoRouter's refreshListenable will handle the redirect
            },
          )
        ],
      ),
      body: const Center(
        child: Text('Welcome!'),
      ),
    );
  }
}
