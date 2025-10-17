import 'package:flutter/material.dart';
import '../widgets/input.dart';
import '../widgets/button.dart';
import '../services/user_service.dart';
import '../utils/validators.dart';
import '../constants/index.dart';

class LoginPage extends StatefulWidget {
  final dynamic userService; // allow injecting a fake in tests; kept dynamic to avoid import cycles
  const LoginPage({super.key, this.userService});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? errorMessage;

  // If a userService is provided via widget for testing, use it; otherwise create a real one
  late final _userService = widget.userService ?? UserService();

  Future<void> _onLogin() async {
    setState(() => errorMessage = null);
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (!isUsernameOrEmailValid(email)) {
      setState(() => errorMessage = 'Please enter a valid email or username');
      return;
    }

    // For login, accept any non-empty password. Password strength checks are
    // reserved for registration flows.
    if (password.isEmpty) {
      setState(() => errorMessage = 'Please enter your password');
      return;
    }

    try {
      await _userService.login(email, password);
      if (!mounted) return;
      Navigator.pushNamed(context, AppStrings.homeRoute);
    } catch (e) {
      setState(() => errorMessage = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            AppInput(label: 'Email', controller: _emailController),
            const SizedBox(height: 12),
            AppInput(
              label: 'Password',
              controller: _passwordController,
              obscureText: true,
            ),
            if (errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            const SizedBox(height: 20),
            AppButton(label: 'Login', onPressed: _onLogin),
          ],
        ),
      ),
    );
  }
}
