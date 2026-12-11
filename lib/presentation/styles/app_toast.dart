import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import 'app_text.dart';

class AppToast {
  static void showSuccessToast({required String title, BuildContext? context, String? description}) {
    Toastification().show(
      title: Text(title, style: AppTextStyles.p4),
      description: Text(description ?? '', style: AppTextStyles.p6),
      type: ToastificationType.success,
      closeOnClick: true,
      autoCloseDuration: const Duration(seconds: 3),
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.black.withAlpha(164)),
    );
  }

  static void showErrorToast({required String title, BuildContext? context, String? description}) {
    Toastification().show(
      title: Text(title, style: AppTextStyles.p4),
      description: Text(description ?? '', style: AppTextStyles.p6),
      type: ToastificationType.error,
      closeOnClick: true,
      autoCloseDuration: const Duration(seconds: 3),
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.black.withAlpha(164)),
    );
  }
}
