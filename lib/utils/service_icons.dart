import 'package:flutter/material.dart';

class ServiceIcons {
  static IconData get(String key) {
    switch (key) {
      case 'fan':
        return Icons.air;
      case 'ac':
        return Icons.ac_unit;
      case 'fridge':
        return Icons.kitchen;
      case 'induction':
        return Icons.local_fire_department;
      case 'ro':
        return Icons.water_drop;
      case 'extra':
        return Icons.electrical_services;
      default:
        return Icons.build;
    }
  }
}
