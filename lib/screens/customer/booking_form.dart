import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../../l10n/app_strings.dart';
import '../../models/booking_model.dart';
import '../../models/service_model.dart';
import '../../services/auth_service.dart';
import '../../services/booking_service.dart';
import '../../services/language_service.dart';

class BookingForm extends StatefulWidget {
  final ServiceModel service;
  const BookingForm({super.key, required this.service});
  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final _complaint = TextEditingController();
  final _address = TextEditingController();
  final _phone = TextEditingController();
  XFile? _photo;
  DateTime _date = DateTime.now().add(const Duration(days: 1));
  bool _saving = false;

  Future<void> _pickPhoto(ImageSource src) async {
    final img = await ImagePicker().pickImage(source: src);
    if (img != null) setState(() => _photo = img);
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (d != null) setState(() => _date = d);
  }

  Future<void> _submit() async {
    final s = AppStrings(LanguageService.lang);
    if (_complaint.text.isEmpty ||
        _address.text.isEmpty ||
        _phone.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(s.t('fill_all'))));
      return;
    }

    final user = await AuthService.currentUser();
    if (user == null) return;

    setState(() => _saving = true);

    final b = BookingModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      customerEmail: user.email,
      customerName: user.name,
      phone: _phone.text.trim(),
      address: _address.text.trim(),
      serviceId: widget.service.id,
      serviceName: LanguageService.lang == 'ta'
          ? widget.service.nameTa
          : widget.service.nameEn,
      complaint: _complaint.text.trim(),
      photoPath: _photo?.path,
      preferredDate: DateFormat('yyyy-MM-dd').format(_date),
      createdAt: DateTime.now().toIso8601String(),
    );

    await BookingService.add(b);

    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking placed successfully! ✅')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(LanguageService.lang);
    final name = LanguageService.lang == 'ta'
        ? widget.service.nameTa
        : widget.service.nameEn;
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _complaint,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Complaint / Issue details',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _address,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Address',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_today),
                    label: Text(DateFormat('dd MMM yyyy').format(_date)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Upload Photo (optional)',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => _pickPhoto(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Camera'),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: () => _pickPhoto(ImageSource.gallery),
                  icon: const Icon(Icons.photo),
                  label: const Text('Gallery'),
                ),
              ],
            ),
            if (_photo != null) ...[
              const SizedBox(height: 10),
              if (!kIsWeb)
                Image.file(File(_photo!.path), height: 120)
              else
                Text('Photo selected: ${_photo!.name}'),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving ? null : _submit,
                child: _saving
                    ? const CircularProgressIndicator()
                    : Text(s.t('signup') == 'Sign Up'
                        ? 'Place Booking'
                        : 'பதிவு செய்'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
