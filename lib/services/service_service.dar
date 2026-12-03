import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/service_model.dart';

class ServiceService {
  static const _key = 'services';

  static List<ServiceModel> _defaults() => [
        ServiceModel(id: 'fan', nameEn: 'Fan Repair', nameTa: 'ஃபேன் பழுது', icon: 'fan'),
        ServiceModel(id: 'ac', nameEn: 'AC Service', nameTa: 'ஏசி சேவை', icon: 'ac'),
        ServiceModel(id: 'fridge', nameEn: 'Fridge Repair', nameTa: 'பிரிட்ஜ் பழுது', icon: 'fridge'),
        ServiceModel(id: 'induction', nameEn: 'Induction Stove', nameTa: 'இண்டக்ஷன் அடுப்பு', icon: 'induction'),
        ServiceModel(id: 'ro', nameEn: 'RO Purifier', nameTa: 'ஆர்.ஓ பியூரிஃபையர்', icon: 'ro'),
        ServiceModel(id: 'extra', nameEn: 'Extra (Other)', nameTa: 'மற்றவை', icon: 'extra'),
      ];

  static Future<List<ServiceModel>> getServices() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) {
      final list = _defaults();
      await prefs.setString(
          _key, jsonEncode(list.map((e) => e.toMap()).toList()));
      return list;
    }
    final List decoded = jsonDecode(raw);
    return decoded
        .map((e) => ServiceModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> addService(ServiceModel s) async {
    final list = await getServices();
    list.add(s);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _key, jsonEncode(list.map((e) => e.toMap()).toList()));
  }

  static Future<void> deleteService(String id) async {
    final list = await getServices();
    list.removeWhere((e) => e.id == id);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _key, jsonEncode(list.map((e) => e.toMap()).toList()));
  }
}
