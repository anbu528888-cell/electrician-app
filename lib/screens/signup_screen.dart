import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../services/auth_service.dart';
import '../services/language_service.dart';
import 'role_select_screen.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _pass = TextEditingController();
  final _adminCode = TextEditingController();
  bool _isAdmin = false;

  Future<void> _doSignup() async {
    final s = AppStrings(LanguageService.lang);
    if (_name.text.isEmpty ||
        _email.text.isEmpty ||
        _phone.text.isEmpty ||
        _pass.text.isEmpty) {
      _msg(s.t('fill_all'));
      return;
    }

    // Admin code check
    String role = 'customer';
    if (_isAdmin) {
      if (_adminCode.text.trim() != 'SKADMIN2024') {
        _msg('Wrong Admin Code');
        return;
      }
      role = 'admin';
    }

    final ok = await AuthService.signup(
      UserModel(
        name: _name.text.trim(),
        email: _email.text.trim(),
        phone: _phone.text.trim(),
        role: role,
      ),
      _pass.text,
    );

    if (!ok) {
      _msg(s.t('email_exists'));
      return;
    }
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const RoleSelectScreen()),
      (_) => false,
    );
  }

  void _msg(String m) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(LanguageService.lang);
    return Scaffold(
      appBar: AppBar(title: Text(s.t('signup'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _name,
              decoration: InputDecoration(labelText: s.t('name')),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _email,
              decoration: InputDecoration(labelText: s.t('email')),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phone,
              decoration: InputDecoration(labelText: s.t('phone')),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _pass,
              decoration: InputDecoration(labelText: s.t('password')),
              obscureText: true,
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('Register as Admin'),
              value: _isAdmin,
              onChanged: (v) => setState(() => _isAdmin = v),
            ),
            if (_isAdmin)
              TextField(
                controller: _adminCode,
                decoration: const InputDecoration(
                    labelText: 'Admin Secret Code (SKADMIN2024)'),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _doSignup,
              child: Text(s.t('signup')),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()));
              },
              child: Text(s.t('have_account')),
            ),
          ],
        ),
      ),
    );
  }
}
