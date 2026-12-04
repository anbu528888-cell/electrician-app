import 'package:flutter/material.dart';
import '../../l10n/app_strings.dart';
import '../../models/service_model.dart';
import '../../services/auth_service.dart';
import '../../services/language_service.dart';
import '../../services/service_service.dart';
import 'profile_screen.dart';
import 'profile_screen.dart';
import '../../utils/service_icons.dart';
import '../login_screen.dart';
import 'booking_form.dart';
import 'my_bookings.dart';

class CustomerHome extends StatefulWidget {
  const CustomerHome({super.key});
  @override
  State<CustomerHome> createState() => _CustomerHomeState();
}

class _CustomerHomeState extends State<CustomerHome> {
  List<ServiceModel> _services = [];
  bool _loading = true;
  UserModel? _user;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await ServiceService.getServices();
    final u = await AuthService.currentUser();
    if (!mounted) return;
    setState(() {
      _services = s;
      _user = u;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(LanguageService.lang);
    return Scaffold(
      appBar: AppBar(
        title: Text(s.t('app_name')),
        actions: [

          IconButton(
  icon: const Icon(Icons.person),
  onPressed: () {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => const ProfileScreen()));
  },
),

          IconButton(
  icon: const Icon(Icons.person),
  onPressed: () {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => const ProfileScreen()));
  },
),
          
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MyBookings()),
              );
            },
          ),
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
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    '${s.t('welcome')}, ${_user?.name ?? ''}',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.1,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: _services.length,
                    itemBuilder: (_, i) {
                      final svc = _services[i];
                      final name = LanguageService.lang == 'ta'
                          ? svc.nameTa
                          : svc.nameEn;
                      return Card(
                        elevation: 4,
                        child: InkWell(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BookingForm(service: svc),
                              ),
                            );
                            _load();
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(ServiceIcons.get(svc.icon),
                                  size: 50, color: Colors.blue),
                              const SizedBox(height: 10),
                              Text(
                                name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
