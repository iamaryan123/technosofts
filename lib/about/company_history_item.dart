// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';

class CompanyHistoryItem extends StatelessWidget {
  String date;
  String title;
  String description;
  IconData icon;

  CompanyHistoryItem({Key? key, required this.date, required this.title, required this.description, required this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: gradientStartColor.withOpacity(0.2), borderRadius: BorderRadius.circular(100)),
          child: Icon(
            icon,
            color: gradientStartColor,
          ),
        ),
        SizedBox(width: 15),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(date, style: TextStyle(color: Colors.black.withOpacity(0.5), fontSize: 14)),
              Text(title, style: TextStyle(color: gradientStartColor, fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text(
                description,
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
