import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

class FindUs extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        GestureDetector(
          onTap: () {
            launch("tel://+92524270068");
          },
          child: Container(
            height: 5.h,
            width: 10.w,
            color: Colors.white,
            child: Icon(Icons.support_agent),
          ),
        ),
        SizedBox(height: 5),
        GestureDetector(
          onTap: () {
            launch("tel://+923038466791");
          },
          child: Container(
            height: 5.h,
            width: 10.w,
            color: Colors.white,
            child: Icon(Icons.phone),
          ),
        ),
        SizedBox(height: 5),
        GestureDetector(
          onTap: () {
            launch("mailto:info@technosofts.net");
          },
          child: Container(
            height: 5.h,
            width: 10.w,
            color: Colors.white,
            child: Icon(Icons.email_outlined),
          ),
        ),
      ],
    );
  }
}
