import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:toastification/toastification.dart';

import 'app_text.dart';

class AppToast {
  static void showSuccessToast({BuildContext? context, required String title, String? description}) {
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

  static void showErrorToast({BuildContext? context, required String title, String? description}) {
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
