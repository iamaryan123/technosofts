import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

SystemUiOverlayStyle statuBarColor() {
  return SystemUiOverlayStyle(
    statusBarColor: Colors.white, statusBarIconBrightness: Brightness.dark, // transparent status bar
  );
}
