import 'package:flutter/material.dart';
import '../../models/booking_model.dart';
import '../../services/booking_service.dart';

class BookingDetailAdmin extends StatefulWidget {
  final BookingModel booking;
  const BookingDetailAdmin({super.key, required this.booking});
  @override
  State<BookingDetailAdmin> createState() => _BookingDetailAdminState();
}

class _BookingDetailAdminState extends State<BookingDetailAdmin> {
  late String _serviceMode;
  late String _status;
  DateTime? _fixedDate;
  bool _saving = false;

  static const modes = ['On-Spot', 'Pickup & Drop', 'Inspection'];
  static const statuses = [
    'Pending',
    'Confirmed',
    'In-Progress',
    'Completed',
    'Delivered'
  ];

  @override
  void initState() {
    super.initState();
    _serviceMode = 'On-Spot';
    _status = widget.booking.status;
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _fixedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 60)),
    );
    if (d != null) setState(() => _fixedDate = d);
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    // status update only (mode + date future-ல extend பண்ணலாம்)
    final updated = BookingModel(
      id: widget.booking.id,
      customerEmail: widget.booking.customerEmail,
      customerName: widget.booking.customerName,
      phone: widget.booking.phone,
      address: widget.booking.address,
      serviceId: widget.booking.serviceId,
      serviceName: widget.booking.serviceName,
      complaint: widget.booking.complaint,
      photoPath: widget.booking.photoPath,
      preferredDate: _fixedDate != null
    ? '${_fixedDate!.day}/${_fixedDate!.month}/${_fixedDate!.year}'
    : widget.booking.preferredDate,
      status: _status,
      createdAt: widget.booking.createdAt,
    );
    await BookingService.update(updated);
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Updated ✅')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _section('Customer', [
              'Name: ${b.customerName}',
              'Email: ${b.customerEmail}',
              'Phone: ${b.phone}',
              'Address: ${b.address}',
            ]),
            _section('Service', [
              'Service: ${b.serviceName}',
              'Complaint: ${b.complaint}',
              'Preferred Date: ${b.preferredDate}',
            ]),
            const SizedBox(height: 16),
            const Text('Service Mode',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: modes
                  .map((m) => ChoiceChip(
                        label: Text(m),
                        selected: _serviceMode == m,
                        onSelected: (_) =>
                            setState(() => _serviceMode = m),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.calendar_today),
              label: Text(_fixedDate == null
                  ? 'Fix Date & Time'
                  : 'Date: ${_fixedDate!.day}/${_fixedDate!.month}/${_fixedDate!.year}'),
              onPressed: _pickDate,
            ),
            const SizedBox(height: 16),
            const Text('Update Status',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _status,
              items: statuses
                  .map((s) =>
                      DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) => setState(() => _status = v!),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const CircularProgressIndicator()
                    : const Text('Save Changes'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<String> lines) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            ...lines.map((l) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(l),
                )),
          ],
        ),
      ),
    );
  }
}
