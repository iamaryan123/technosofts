// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';

class AboutItem extends StatelessWidget {
  String text;
  IconData icon;
  Function()? onPress;

  AboutItem({Key? key, required this.text, required this.icon, this.onPress}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(color: gradientStartColor.withOpacity(0.15), borderRadius: BorderRadius.circular(100)),
        child: Icon(
          icon,
          color: gradientStartColor,
        ),
      ),
      minLeadingWidth: 20,
      visualDensity: VisualDensity(vertical: -2),
      onTap: onPress,
      title: Text(
        text,
        style: TextStyle(
          fontSize: 16,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        size: 20,
      ),
    );
  }
}
