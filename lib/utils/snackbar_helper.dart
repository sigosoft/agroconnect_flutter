import 'package:flutter/material.dart';

import 'app_toast.dart';

/// Kept for existing call sites; now shows a toast instead of a snackbar.
class SnackBarHelper {
  static const Color successColor = Color(0xFF1B834F);
  static const Color errorColor = Colors.redAccent;

  static void showSuccess(String title, String message) {
    AppToast.show(
      title,
      message,
      backgroundColor: successColor,
      duration: const Duration(seconds: 3),
    );
  }

  static void showError(String title, String message) {
    AppToast.show(
      title,
      message,
      backgroundColor: errorColor,
      duration: const Duration(seconds: 3),
    );
  }
}
