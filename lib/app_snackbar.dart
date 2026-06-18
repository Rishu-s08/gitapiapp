import 'package:flutter/material.dart';
import 'package:gitapiapp/globals.dart';

class AppSnackbar {
  static void show(
    String message
  ){
    final context = navigatorKey.currentContext;
    if (context == null) {
      return;
    }

    final messanger = ScaffoldMessenger.of(context);
    messanger.clearSnackBars();
    messanger.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 10),
      ),
    );
  }
}