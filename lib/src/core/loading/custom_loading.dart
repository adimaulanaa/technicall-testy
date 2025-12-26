import 'package:flutter/material.dart';
import 'package:technical_test/src/core/loading/loading.dart';

class LoadingDialog {
  static bool _isShowing =
      false; // Menambahkan variabel statis untuk tracking status loading

  static bool get isShowing =>
      _isShowing; // Getter untuk memeriksa apakah dialog sedang ditampilkan

  static void show(BuildContext context, [String text = 'Tunggu Sebentar']) {
    if (!_isShowing) {
      _isShowing = true;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => UIDialogLoading(text: text),
      );
    }
  }

  static void hide(BuildContext context) {
    if (_isShowing) {
      _isShowing = false;
      if (Navigator.canPop(context)) Navigator.pop(context);
    }
  }
}
