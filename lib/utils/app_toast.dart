import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// App-wide toast message. Replaces Get.snackbar everywhere.
/// Same positional arguments (title, message); style arguments are optional.
class AppToast {
  static OverlayEntry? _entry;
  static Timer? _timer;

  static void show(
    String title,
    String message, {
    // Accepted for drop-in compatibility with Get.snackbar; the toast is
    // always shown at the bottom.
    SnackPosition? snackPosition,
    Color? backgroundColor,
    Color? colorText,
    EdgeInsets? margin,
    double? borderRadius,
    Duration duration = const Duration(seconds: 2),
  }) {
    final overlay = Get.key.currentState?.overlay ??
        (Get.overlayContext != null
            ? Overlay.maybeOf(Get.overlayContext!, rootOverlay: true)
            : null);
    if (overlay == null) return;

    _dismiss();

    final bg = backgroundColor ?? const Color(0xFF323232);
    final fg = colorText ?? Colors.white;
    final bottom = MediaQuery.maybeOf(overlay.context)?.padding.bottom ?? 0;

    final entry = OverlayEntry(
      builder: (_) => Positioned(
        left: 24,
        right: 24,
        bottom: bottom + 48,
        child: IgnorePointer(
          child: Material(
            color: Colors.transparent,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title.isNotEmpty)
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: fg,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    if (message.isNotEmpty)
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: fg, fontSize: 13),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    _entry = entry;
    overlay.insert(entry);
    _timer = Timer(duration, _dismiss);
  }

  static void _dismiss() {
    _timer?.cancel();
    _timer = null;
    _entry?.remove();
    _entry = null;
  }
}
