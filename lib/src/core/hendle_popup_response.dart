import 'package:flutter/material.dart';
import 'package:technical_test/src/core/dialog_popup.dart';

class ErrorDialog {
  static Future<void> show(
    BuildContext context,
    String message, {
    String title = "Gagal",
    String confirmText = 'OK',
  }) {
    return UIDialog.popup(
      context: context,
      title: title,
      subtitle: message,
      icons: "assets/close-circle.svg",
      confirmText: confirmText,
    );
  }
}

class SuccessDialog {
  static Future<void> show(
    BuildContext context,
    String message, {
    String title = "Berhasil",
    String confirmText = 'OK',
  }) {
    return UIDialog.popup(
      context: context,
      title: title,
      subtitle: message,
      icons: "assets/close-circle.svg",
      confirmText: confirmText,
    );
  }
}
