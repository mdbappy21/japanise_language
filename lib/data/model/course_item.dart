import 'package:flutter/material.dart';

class CourseItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool comingSoon;
  final VoidCallback? onTap;

  CourseItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    this.comingSoon = false,
    this.onTap,
  });
}