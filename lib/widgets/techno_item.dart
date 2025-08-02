// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

import '../constants.dart';

class TechnoItem extends StatelessWidget {
  IconData icon;
  String text;
  Function()? onPress;
  double? iconSize;

  TechnoItem({Key? key, required this.icon, required this.text, this.onPress, this.iconSize}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 55,
          height: 55,
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: gradientStartColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: onPress,
            icon: Icon(
              icon,
              color: gradientStartColor,
              size: iconSize ?? 28,
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black, fontSize: 12),
        )
      ],
    );
  }
}
