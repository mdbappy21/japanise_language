import 'package:flutter/material.dart';

class SuggestionChip extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final IconData? icon;

  const SuggestionChip({
    super.key,
    required this.text,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: icon != null
          ? Icon(
        icon,
        size: 18,
      )
          : null,
      label: Text(text),
      onPressed: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
    );
  }
}