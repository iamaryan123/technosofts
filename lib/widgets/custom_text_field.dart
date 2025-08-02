// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';

class CustomTextField extends StatefulWidget {
  String? Function(String?)? validator;
  bool requiredField;
  FocusNode? focusNode;
  TextEditingController? controller;
  Function(String)? onChange;
  double borderRadius;
  String heading;
  int? maxLines;
  TextInputType? keyboardType;
  bool enabled;

  CustomTextField(
      {Key? key,
      this.validator,
      this.focusNode,
      this.controller,
      this.onChange,
      this.requiredField = false,
      this.heading = "",
      this.maxLines,
      this.borderRadius = 100,
      this.enabled = true,
      this.keyboardType})
      : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  OutlineInputBorder getBorder({Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      borderSide: BorderSide(
        color: color ?? Colors.transparent,
        width: 2,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: widget.enabled,
      maxLines: widget.maxLines,
      controller: widget.controller,
      focusNode: widget.focusNode,
      validator: (val) {
        if (widget.requiredField && (val == null || val.isEmpty)) {
          return "${widget.heading.isEmpty ? "Field" : widget.heading} Required*";
        }
        if (widget.validator != null) {
          return widget.validator!(val);
        }
        return null;
      },
      onChanged: widget.onChange,
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        labelText: widget.heading,
        alignLabelWithHint: true,
        labelStyle: TextStyle(color: widget.enabled ? Colors.grey : Colors.grey.withOpacity(0.4), fontSize: 14),
        floatingLabelStyle: TextStyle(color: gradientStartColor),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        border: getBorder(),
        enabledBorder: getBorder(),
        errorBorder: getBorder(color: Colors.redAccent),
        focusedBorder: getBorder(color: gradientStartColor),
        focusedErrorBorder: getBorder(color: Colors.redAccent),
        disabledBorder: getBorder(color: Colors.transparent),
        fillColor: Colors.grey.withOpacity(0.1),
        filled: true,
      ),
    );
  }
}
