import 'package:delivery_tracker/presentation/styles/app_colors.dart';
import 'package:flutter/material.dart';

import '../../utils/extensions.dart';
import 'app_text.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onPressed,
    this.label = 'App Button',
    this.backgroundColor,
    this.labelColor,
    this.isDisabled = false,
    this.icon,
  });

  final VoidCallback? onPressed;
  final String label;
  final bool isEnabled = true;
  final Color? backgroundColor;
  final Color? labelColor;
  final bool isDisabled;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: IgnorePointer(
        ignoring: isDisabled,
        child: Opacity(
          opacity: isDisabled ? 0.5 : 1,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: backgroundColor ?? AppColors.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            child: Row(
              mainAxisAlignment: .center,
              children: [
                if (icon != null) ...[icon!, horizontalSpace(4)],
                Text(label, style: AppTextStyles.p2.bold.colored(labelColor ?? AppColors.white)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
