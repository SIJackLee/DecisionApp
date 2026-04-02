import 'package:flutter/material.dart';

enum CategoryType {
  instant,
  fiveMinutes,
  brainFight,
}

class Category {
  final CategoryType type;
  final String title;
  final String subtitle;
  final IconData icon;

  const Category({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

