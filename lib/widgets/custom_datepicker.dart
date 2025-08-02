// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';

class CustomDatePicker extends StatefulWidget {
  String heading;
  String value;
  Function(String, DateTime)? onValueChange;
  DateTime? from;
  DateTime? to;
  bool enable;

  CustomDatePicker({Key? key, required this.heading, this.value = "", this.onValueChange, this.enable = true, this.from, this.to}) : super(key: key);

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  DateTime selectedDate = DateTime.now();
  String _value = "";

  String _getDateNumber(int value) {
    final val = value.toString();
    if (val.length == 1) {
      return "0$val";
    }
    return val;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: widget.from ?? DateTime(1900, 1),
      lastDate: widget.to ?? DateTime(4000),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        _value = "${selectedDate.year}-${_getDateNumber(selectedDate.month)}-${_getDateNumber(selectedDate.day)}";
      });
      widget.onValueChange!(_value, selectedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        borderRadius: const BorderRadius.all(
          Radius.circular(20),
        ),
        border: Border.all(
          color: Colors.transparent,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.heading,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: widget.enable ? Colors.grey : Colors.grey.withOpacity(0.3)),
                ),
                (widget.value == "" || widget.value == "null") && _value == ""
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Text(
                          _value == "" ? widget.value : _value,
                          style: TextStyle(color: widget.enable ? Colors.black : Colors.grey, fontSize: 16),
                        ),
                      ),
              ],
            ),
          ),
          InkWell(
            onTap: widget.enable ? () => _selectDate(context) : () {},
            child: Icon(
              Icons.date_range,
              color: widget.enable ? Colors.grey : Colors.grey.withOpacity(0.3),
            ),
          ),
        ],
      ),
    );
  }
}
