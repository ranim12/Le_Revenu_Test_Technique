import 'package:flutter/material.dart';

class Category {
  const Category({required this.name, required this.icon, required this.color});

  final String name;
  final IconData icon;
  final Color color;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Category && other.name == name;
  }

  @override
  int get hashCode => name.hashCode;
}
