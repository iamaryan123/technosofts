// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';

class CareerItem extends StatelessWidget {
  String text;
  String subTitle;
  String image;
  Function()? onPress;

  CareerItem({Key? key, required this.text, required this.image, this.onPress, this.subTitle = ""}) : super(key: key);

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
            clipBehavior: Clip.antiAlias,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(color: gradientStartColor.withOpacity(0.15), borderRadius: BorderRadius.circular(100)),
            child: Image.asset(image),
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
          // Divider(),
          // SizedBox(
          //   height: 10,
          // ),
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
              child: Text(
                "Apply",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
