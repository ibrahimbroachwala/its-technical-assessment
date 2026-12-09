import 'package:delivery_tracker/presentation/styles/app_colors.dart';
import 'package:flutter/material.dart';

import 'app_text.dart';

class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.onPressed,
    this.label = 'App Button',
    this.backgroundColor,
    this.labelColor,
  });

  final VoidCallback onPressed;
  final String label;
  final bool isEnabled = true;
  final Color? backgroundColor;
  final Color? labelColor;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: widget.backgroundColor ?? AppColors.accentColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        child: Text(widget.label, style: AppTextStyles.p2.bold.colored(widget.labelColor ?? AppColors.white)),
      ),
    );
  }
}
