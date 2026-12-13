import 'package:flutter/material.dart';

class SchoolStatusBadge extends StatelessWidget {
  final String status;

  const SchoolStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status.toLowerCase()) {
      'active' => const Color(0xFF16A34A),
      'pending' => const Color(0xFFD97706),
      'suspended' => const Color(0xFFDC2626),
      _ => Colors.blueGrey,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
