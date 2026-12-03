import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/booking_model.dart';

class BookingService {
  static const _key = 'bookings';

  static Future<List<BookingModel>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key) ?? '[]';
    final List decoded = jsonDecode(raw);
    return decoded
        .map((e) => BookingModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<List<BookingModel>> getByCustomer(String email) async {
    final all = await getAll();
    return all.where((b) => b.customerEmail == email).toList();
  }

  static Future<void> add(BookingModel b) async {
    final list = await getAll();
    list.add(b);
    await _save(list);
  }

  static Future<void> update(BookingModel b) async {
    final list = await getAll();
    final i = list.indexWhere((e) => e.id == b.id);
    if (i >= 0) list[i] = b;
    await _save(list);
  }

  static Future<void> _save(List<BookingModel> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _key, jsonEncode(list.map((e) => e.toMap()).toList()));
  }
}
