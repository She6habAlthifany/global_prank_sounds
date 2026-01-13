import 'package:flutter/material.dart';

class PrankCategory {
  final String id;
  final String name;
  final String imagePath;
  final Color themeColor; // لون مخصص لكل تصنيف في الواجهة

  PrankCategory({
    required this.id,
    required this.name,
    required this.imagePath,
    this.themeColor = Colors.blue,
  });
}