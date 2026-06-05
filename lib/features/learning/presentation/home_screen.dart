import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routing/route_names.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final isGuest = user?.isAnonymous ?? false;

    return Scaffold(
      appBar: AppBar(
        title: const Text('C++ Quest'),
        actions: [
          IconButton(onPressed: () { context.go(RouteNames.profile); }, icon: const Icon(Icons.person)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(isGuest ? 'Hello, Guest Learner!' : 'Hello, ${user?.displayName ?? "Learner"}!',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Text('Authentication Phase is working.'),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.code),
              title: const Text('Beginner World'),
              subtitle: const Text('Lessons will be added in Phase 2.'),
              trailing: const Icon(Icons.lock_open),
            ),
          ),
        ],
      ),
    );
  }
}