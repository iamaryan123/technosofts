// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';

class ProcessItem extends StatelessWidget {
  String title;
  String description;
  IconData icon;
  int index;

  ProcessItem({Key? key, required this.title, required this.description, required this.icon, required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
          )
        ],
      ),
      child: Column(
        children: [
          Container(
            child: Icon(
              icon,
              color: gradientStartColor,
              size: 30,
            ),
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: gradientStartColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text("Step $index"),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(color: gradientStartColor, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black.withOpacity(0.5), fontSize: 14),
          ),
        ],
      ),
    );
  }
}
