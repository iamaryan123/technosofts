// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/portfolio/portfoliolist.dart';

import '../utils/statusbar_manager.dart';

class Portfolio_Page extends StatefulWidget {
  @override
  _Portfolio_PageState createState() => _Portfolio_PageState();
}

class _Portfolio_PageState extends State<Portfolio_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        systemOverlayStyle: statuBarColor(),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: gradientStartColor,
        ),
      ),
      body: Portfolio_Servcies(),
    );
  }
}
