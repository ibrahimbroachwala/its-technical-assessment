import 'package:delivery_tracker/presentation/styles/app_colors.dart';
import 'package:flutter/material.dart';

class AppButton extends StatefulWidget {
  const AppButton({super.key, required this.onPressed, this.label = 'App Button'});

  final VoidCallback onPressed;
  final String label;
  final bool isEnabled = true;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      ),
      child: Text(
        widget.label,
        style: TextStyle(color: Colors.white, fontSize: 16.0, fontWeight: FontWeight.bold),
      ),
    );
  }
}
