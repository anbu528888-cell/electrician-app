import 'package:flutter/material.dart';
import '../../l10n/app_strings.dart';
import '../../models/booking_model.dart';
import '../../services/auth_service.dart';
import '../../services/booking_service.dart';
import '../../services/language_service.dart';
import '../login_screen.dart';
import 'booking_detail_admin.dart';
import 'manage_services.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});
  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  List<BookingModel> _all = [];
  List<BookingModel> _filtered = [];
  String _filter = 'All';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await BookingService.getAll();
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    if (!mounted) return;
    setState(() {
      _all = list;
      _applyFilter();
      _loading = false;
    });
  }

  void _applyFilter() {
    if (_filter == 'All') {
      _filtered = _all;
    } else {
      _filtered = _all.where((b) => b.status == _filter).toList();
    }
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'Pending': return Colors.orange;
      case 'Confirmed': return Colors.blue;
      case 'In-Progress': return Colors.purple;
      case 'Completed': return Colors.green;
      case 'Delivered': return Colors.teal;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(LanguageService.lang);
    final pending = _all.where((b) => b.status == 'Pending').length;
    final completed = _all.where((b) => b.status == 'Completed').length;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.t('dashboard')),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Manage Services',
            onPressed: () async {
              await Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ManageServices()));
              _load();
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _load,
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
              children: [
                // Stats row
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      _statCard('Total', _all.length, Colors.blue),
                      const SizedBox(width: 8),
                      _statCard('Pending', pending, Colors.orange),
                      const SizedBox(width: 8),
                      _statCard('Done', completed, Colors.green),
                    ],
                  ),
                ),
                // Filter chips
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: ['All', 'Pending', 'Confirmed', 'In-Progress', 'Completed', 'Delivered']
                        .map((f) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(f),
                                selected: _filter == f,
                                onSelected: (_) {
                                  setState(() {
                                    _filter = f;
                                    _applyFilter();
                                  });
                                },
                              ),
                            ))
                        .toList(),
                  ),
                ),
                const SizedBox(height: 8),
                // Bookings list
                Expanded(
                  child: _filtered.isEmpty
                      ? const Center(child: Text('No bookings'))
                      : RefreshIndicator(
                          onRefresh: _load,
                          child: ListView.builder(
                            padding: const EdgeInsets.all(12),
                            itemCount: _filtered.length,
                            itemBuilder: (_, i) {
                              final b = _filtered[i];
                              return Card(
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: _statusColor(b.status),
                                    child: Text(b.serviceName.isNotEmpty
                                        ? b.serviceName[0]
                                        : '?'),
                                  ),
                                  title: Text(b.serviceName,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  subtitle: Text(
                                      '${b.customerName}\n${b.complaint}',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis),
                                  trailing: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: _statusColor(b.status),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(b.status,
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 11)),
                                  ),
                                  onTap: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            BookingDetailAdmin(booking: b),
                                      ),
                                    );
                                    _load();
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
    );
  }

  Widget _statCard(String label, int value, Color c) {
    return Expanded(
      child: Card(
        color: c.withOpacity(0.15),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text('$value',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: c)),
              Text(label, style: TextStyle(fontSize: 12, color: c)),
            ],
          ),
        ),
      ),
    );
  }
}
