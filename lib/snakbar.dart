// ignore_for_file: unnecessary_string_interpolations

import 'package:flutter/material.dart';

class CustomWidgets {
  CustomWidgets._();
  static buildErrorSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        content: Text("$message"),
      ),
    );
  }

  static buildSucessSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Text("$message"),
      ),
    );
  }

  static buildWarningSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar( 
      SnackBar(
        backgroundColor: Colors.yellow.shade800,
        content: Text("$message"),
      ),
    );
  }

  static buildsimpleSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("$message"),
      ),
    );
  }
}
