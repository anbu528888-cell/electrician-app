import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../services/auth_service.dart';
import '../services/language_service.dart';
import 'customer/home_screen.dart';
import 'admin/admin_home.dart';

class RoleSelectScreen extends StatefulWidget {
  const RoleSelectScreen({super.key});
  @override
  State<RoleSelectScreen> createState() => _RoleSelectScreenState();
}

class _RoleSelectScreenState extends State<RoleSelectScreen> {
  UserModel? _user;

  @override
  void initState() {
    super.initState();
    AuthService.currentUser().then((u) => setState(() => _user = u));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(LanguageService.lang);
    return Scaffold(
      appBar: AppBar(title: Text(s.t('select_role'))),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text('${s.t('welcome')}, ${_user?.name ?? ''}',
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            _roleCard(
              icon: Icons.person,
              title: s.t('customer'),
              desc: s.t('customer_desc'),
              color: Colors.blue,
              onTap: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerHome()),
              ),
            ),
            const SizedBox(height: 16),
            _roleCard(
              icon: Icons.admin_panel_settings,
              title: s.t('admin'),
              desc: s.t('admin_desc'),
              color: Colors.orange,
              onTap: () {
                if (_user?.role == 'admin') {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const AdminHome()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Not an admin account')),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleCard({
    required IconData icon,
    required String title,
    required String desc,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        child: ListTile(
          leading: Icon(icon, size: 40, color: color),
          title: Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(desc),
          trailing: const Icon(Icons.arrow_forward_ios),
        ),
      ),
    );
  }
}
