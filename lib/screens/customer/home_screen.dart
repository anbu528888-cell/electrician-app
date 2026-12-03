import 'package:flutter/material.dart';
import '../../l10n/app_strings.dart';
import '../../services/language_service.dart';
import '../login_screen.dart';
import '../../services/auth_service.dart';

class CustomerHome extends StatelessWidget {
  const CustomerHome({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppStrings(LanguageService.lang);
    return Scaffold(
      appBar: AppBar(
        title: Text(s.t('home')),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService.logout();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (_) => false,
              );
            },
          ),
        ],
      ),
      body: Center(child: Text(s.t('coming_soon'))),
    );
  }
}
