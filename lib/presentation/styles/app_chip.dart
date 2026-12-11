import 'package:flutter/material.dart';

import 'app_text.dart';

class AppChip extends StatelessWidget {
  const AppChip({required this.label, required this.backgroundColor, super.key});

  final Color backgroundColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: backgroundColor, borderRadius: BorderRadius.circular(32)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Text(label, style: AppTextStyles.p6.bold.colored(Colors.black87))],
      ),
    );
  }
}
