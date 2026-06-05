import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routing/route_names.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/auth_repository.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final authRepository = AuthRepository();

  bool isLoading = false;
  String? errorMessage;

  Future<void> register() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      setState(() { errorMessage = 'Please fill all fields'; });
      return;
    }

    if (password.length < 8) { setState(() { errorMessage = 'Password too short'; }); return; }
    if (password != confirmPassword) { setState(() { errorMessage = 'Passwords do not match'; }); return; }

    setState(() { isLoading = true; errorMessage = null; });
    try {
      await authRepository.register(name: name, email: email, password: password);
      if (mounted) context.go(RouteNames.home);
    } on FirebaseAuthException catch (error) {
      setState(() { errorMessage = readableAuthError(error.code); });
    } catch (_) {
      setState(() { errorMessage = 'Registration failed'; });
    } finally { if (mounted) setState(() { isLoading = false; }); }
  }

  String readableAuthError(String code) {
    switch (code) {
      case 'email-already-in-use': return 'Email already registered';
      case 'invalid-email': return 'Invalid email';
      case 'weak-password': return 'Weak password';
      case 'network-request-failed': return 'Network error';
      default: return 'Error: $code';
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
            const Text('Create account', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Start learning C++ step by step.'),
            const SizedBox(height: 32),
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: confirmPasswordController, obscureText: true, decoration: const InputDecoration(labelText: 'Confirm Password', border: OutlineInputBorder())),
            if (errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(errorMessage!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 20),
            FilledButton(onPressed: isLoading ? null : register, child: Text(isLoading ? 'Please wait...' : 'Register')),
            const SizedBox(height: 16),
            TextButton(onPressed: isLoading ? null : () { context.go(RouteNames.login); }, child: const Text('Already have an account? Login')),
          ],
        ),
      ),
    );
  }
}