import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routing/route_names.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/auth_repository.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final authRepository = AuthRepository();

  bool isLoading = false;
  String? errorMessage;

  Future<void> login() async {
    setState(() { isLoading = true; errorMessage = null; });

    try {
      await authRepository.login(
        email: emailController.text,
        password: passwordController.text,
      );
      if (mounted) context.go(RouteNames.home);
    } on FirebaseAuthException catch (error) {
      setState(() { errorMessage = readableAuthError(error.code); });
    } catch (_) {
      setState(() { errorMessage = 'Something went wrong'; });
    } finally {
      if (mounted) setState(() { isLoading = false; });
    }
  }

  Future<void> continueAsGuest() async {
    setState(() { isLoading = true; errorMessage = null; });
    try {
      await authRepository.continueAsGuest();
      if (mounted) context.go(RouteNames.home);
    } catch (_) {
      setState(() { errorMessage = 'Guest login failed'; });
    } finally {
      if (mounted) setState(() { isLoading = false; });
    }
  }

  String readableAuthError(String code) {
    switch (code) {
      case 'invalid-email': return 'Invalid email';
      case 'user-not-found': case 'wrong-password': return 'Invalid credentials';
      case 'network-request-failed': return 'Network error';
      default: return 'Login failed: $code';
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 40),
            const Text('Welcome back', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Login to continue your C++ journey.'),
            const SizedBox(height: 32),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
            if (errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(errorMessage!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 20),
            FilledButton(onPressed: isLoading ? null : login, child: Text(isLoading ? 'Please wait...' : 'Login')),
            const SizedBox(height: 8),
            OutlinedButton(onPressed: isLoading ? null : continueAsGuest, child: const Text('Continue as Guest')),
            const SizedBox(height: 16),
            TextButton(onPressed: isLoading ? null : () { context.go(RouteNames.register); }, child: const Text('Create an account')),
          ],
        ),
      ),
    );
  }
}