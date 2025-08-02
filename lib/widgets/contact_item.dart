// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';

class ContactItem extends StatelessWidget {
  String text;
  String subTitle;
  IconData icon;
  Function()? onPress;

  ContactItem({Key? key, required this.text, required this.icon, this.onPress, this.subTitle = ""}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(color: gradientStartColor.withOpacity(0.15), borderRadius: BorderRadius.circular(100)),
            child: Icon(
              icon,
              color: gradientStartColor,
              size: 30,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 10),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18,
                color: gradientStartColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            subTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: Colors.black.withOpacity(0.5),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          InkWell(
            onTap: onPress,
            borderRadius: BorderRadius.circular(100),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: gradientStartColor,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Proceed",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 20,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
