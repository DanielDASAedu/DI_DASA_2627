import 'package:material_ui/material_ui.dart';

class Product {
  final int id;
  final String name;
  final String description;
  final String category;
  final double price;
  final IconData icon;
  final Color color;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.icon,
    required this.color,
  });
}
