import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';

import '../utils/statusbar_manager.dart';
import 'components/body.dart';

class ContactUsScreen extends StatelessWidget {
  String title;

  ContactUsScreen({required this.title});

  static String routeName = "/contact_us";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        systemOverlayStyle: statuBarColor(),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: gradientStartColor,
        ),
      ),
      body: Body(title: title),
    );
  }
}
