import 'package:flutter/material.dart';
import 'package:frontend/invoice_list.dart';
import 'package:frontend/login_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _loginService = LoginService();

  bool isLoading = false;

  Future<void> _handleLogin() async {
    final email = _emailController.text;
    final password = _passwordController.text;

    debugPrint('Login: $email, $password');

    setState(() {
      isLoading = true;
    });

    final success = await _loginService.login(email, password);

    if (success && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (context) => const InvoiceListPage(),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Login'),
      ),
      body: Center(
        child: SizedBox(
          width: 400,
          child: Column(
            spacing: 20.0,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Email',
                ),
              ),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
                obscureText: true,
              ),
              ElevatedButton(
                onPressed: isLoading ? null : _handleLogin,
                child: isLoading
                  ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(),)
                  : const Text('Login'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}