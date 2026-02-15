import '../data/auth.dart';
import '../services/auth.dart';
import '../widgets/snackbar_utils.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _loginService = LoginService();
  final _signupService = SignupService();

  bool isLoading = false;

  Future<void> _handleSignup() async {
    if (isLoading) return;
    final email = _emailController.text;
    final password = _passwordController.text;

    setState(() {
      isLoading = true;
    });

    final signupRequest = SignupRequest(email: email, password: password);
    final signupResponse = await _signupService.signup(signupRequest);

    if (signupResponse.success && mounted) {
      final prefs = SharedPreferencesAsync();
      prefs.setString('token', signupResponse.token);
      context.go('/invoice');
    } else if (!signupResponse.success && mounted) {
      SnackbarUtils.showError(context, signupResponse.message);
    }

    setState(() {
      isLoading = false;
    });
  }

  Future<void> _handleLogin() async {
    if (isLoading) return;
    final email = _emailController.text;
    final password = _passwordController.text;

    setState(() {
      isLoading = true;
    });

    final loginRequest = LoginRequest(email: email, password: password);
    final loginResponse = await _loginService.login(loginRequest);

    if (loginResponse.success && mounted) {
      final prefs = SharedPreferencesAsync();
      prefs.setString('token', loginResponse.token);
      context.go('/invoice');
    } else if (!loginResponse.success && mounted) {
      SnackbarUtils.showError(context, loginResponse.message);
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
                onSubmitted: (_) => _handleLogin(),
              ),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
                obscureText: true,
                onSubmitted: (_) => _handleLogin(),
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _handleLogin,
                      child: isLoading
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(),
                            )
                          : const Text('Login'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _handleSignup,
                      child: isLoading
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(),
                            )
                          : const Text('Sign Up'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
