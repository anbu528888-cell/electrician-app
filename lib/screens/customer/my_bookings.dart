import 'package:flutter/material.dart';
import '../../l10n/app_strings.dart';
import '../../models/booking_model.dart';
import '../../services/auth_service.dart';
import '../../services/booking_service.dart';
import '../../services/language_service.dart';

class MyBookings extends StatefulWidget {
  const MyBookings({super.key});
  @override
  State<MyBookings> createState() => _MyBookingsState();
}

class _MyBookingsState extends State<MyBookings> {
  List<BookingModel> _list = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final u = await AuthService.currentUser();
    if (u == null) return;
    final list = await BookingService.getByCustomer(u.email);
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    if (!mounted) return;
    setState(() {
      _list = list;
      _loading = false;
    });
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'Pending':
        return Colors.orange;
      case 'Confirmed':
        return Colors.blue;
      case 'In-Progress':
        return Colors.purple;
      case 'Completed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(LanguageService.lang);
    return Scaffold(
      appBar: AppBar(title: Text(s.t('bookings'))),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _list.isEmpty
              ? Center(child: Text(s.t('coming_soon')))
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _list.length,
                    itemBuilder: (_, i) {
                      final b = _list[i];
                      return Card(
                        child: ListTile(
                          title: Text(b.serviceName,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(b.complaint, maxLines: 2),
                              Text('Date: ${b.preferredDate}'),
                              Text('Status: ${b.status}',
                                  style: TextStyle(
                                      color: _statusColor(b.status),
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                          isThreeLine: true,
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
