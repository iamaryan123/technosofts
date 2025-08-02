// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class TechnologyItem extends StatelessWidget {
  String image;
  String text;

  TechnologyItem({Key? key, required this.image, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                clipBehavior: Clip.antiAlias,
                width: 60,
                height: 60,
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                    // borderRadius: BorderRadius.circular(100),
                    ),
                child: Image.asset(
                  image,
                ),
              ),
              // Container(
              //   clipBehavior: Clip.antiAlias,
              //   width: 50,
              //   height: 50,
              //   decoration: BoxDecoration(
              //     border: Border.all(color: gradientStartColor, width: 1.5),
              //     borderRadius: BorderRadius.circular(100),
              //   ),
              // ),
            ],
          ),
          // SizedBox(height: 10),
          // Text(text),
        ],
      ),
    );
  }
}
