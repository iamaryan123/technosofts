// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';

class CustomButton extends StatefulWidget {
  String text;
  Function()? onPress;
  EdgeInsets? margin;
  bool fullWidth;
  bool enabled;

  CustomButton({Key? key, this.text = "Button", this.onPress, this.margin, this.fullWidth = true, this.enabled = true}) : super(key: key);

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.margin ?? EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: widget.enabled ? widget.onPress : null,
        child: Container(
          width: widget.fullWidth ? double.infinity : null,
          height: 50,
          padding: EdgeInsets.symmetric(horizontal: widget.fullWidth ? 10 : 30),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: widget.enabled ? gradientStartColor : Colors.grey, borderRadius: BorderRadius.circular(100)),
          child: Text(
            widget.text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
