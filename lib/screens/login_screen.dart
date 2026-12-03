import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../services/auth_service.dart';
import '../services/language_service.dart';
import 'signup_screen.dart';
import 'customer/home_screen.dart';
import 'admin/admin_home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();

  Future<void> _doLogin() async {
    final s = AppStrings(LanguageService.lang);
    final user = await AuthService.login(_email.text.trim(), _pass.text);
    if (user == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(s.t('wrong_login'))));
      return;
    }
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) =>
            user.role == 'admin' ? const AdminHome() : const CustomerHome(),
      ),
      (_) => false,
    );
  }

  Future<void> _forgotPassword() async {
    final email = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Forgot Password'),
        content: TextField(
          controller: email,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final ok = await AuthService.userExists(email.text.trim());
              if (!mounted) return;
              Navigator.pop(context);
              if (ok) {
                // For local app: admin reset code share பண்ணு
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Password Reset'),
                    content: const Text(
                        'For security, contact admin to reset password.\n\nAdmin code: SKADMIN2024'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      )
                    ],
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Email not found')),
                );
              }
            },
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }

  Future<void> _toggleLang() async {
    await LanguageService.setLang(
        LanguageService.lang == 'en' ? 'ta' : 'en');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(LanguageService.lang);
    return Scaffold(
      appBar: AppBar(
        title: Text(s.t('app_name')),
        actions: [
          TextButton(
            onPressed: _toggleLang,
            child: Text(
              LanguageService.lang == 'en' ? 'தமிழ்' : 'EN',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Icon(Icons.electrical_services,
                size: 80, color: Colors.blue),
            const SizedBox(height: 30),
            TextField(
              controller: _email,
              decoration: InputDecoration(labelText: s.t('email')),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _pass,
              decoration: InputDecoration(labelText: s.t('password')),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _doLogin,
                child: Text(s.t('login')),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SignupScreen()));
              },
              child: Text(s.t('no_account')),
            ),
            TextButton(
              onPressed: _forgotPassword,
              child: const Text('Forgot Password?'),
            ),
          ],
        ),
      ),
    );
  }
}
