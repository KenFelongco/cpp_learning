import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routing/route_names.dart';
import '../data/auth_repository.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final authRepository = AuthRepository();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(user?.isAnonymous == true ? 'Guest Learner' : user?.displayName ?? 'Learner',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(user?.email ?? 'Guest account'),
          const SizedBox(height: 24),
          const ListTile(leading: Icon(Icons.star), title: Text('XP Total'), subtitle: Text('0 XP')),
          const ListTile(leading: Icon(Icons.emoji_events), title: Text('Level'), subtitle: Text('Level 1')),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () async {
              await authRepository.logout();
              if (context.mounted) context.go(RouteNames.login);
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}