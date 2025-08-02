// ignore_for_file: must_be_immutable


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomDropDownButton extends StatefulWidget {
  String heading;
  String value;
  List<String> items;
  bool updateValue;
  Function(String) onValueChange;

  CustomDropDownButton({
    Key? key,
    this.heading = "",
    required this.value,
    required this.items,
    this.updateValue = true,
    required this.onValueChange,
  }) : super(key: key);

  @override
  State<CustomDropDownButton> createState() => _CustomDropDownButtonState();
}

class _CustomDropDownButtonState extends State<CustomDropDownButton> {
  String _value = "";
  double borderRadius = 20;

  List<String> items = [];
  List<String> fixItems = [];

  @override
  void initState() {
    print(widget.value + " asdasdasd");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme;

    return Container(
      height: 60,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        borderRadius: const BorderRadius.all(
          Radius.circular(20),
        ),
      ),
      child: InkWell(
        onTap: () {
          SystemChrome.setSystemUIOverlayStyle(
            const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
            ),
          );
          fixItems = widget.items;
          items = fixItems;
          showModalBottomSheet(
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            ),
            context: context,
            builder: (context) {
              return StatefulBuilder(
                builder: (context, set) => Padding(
                  padding: MediaQuery.of(context).viewInsets,
                  child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 20,
                          ),
                          child: Column(
                            children: [
                              TextField(
                                onChanged: (val) {
                                  List<String> search = [];
                                  if (val == "") {
                                    items = fixItems;
                                  } else {
                                    for (final ite in items) {
                                      if (ite.toLowerCase().startsWith(val.toLowerCase())) {
                                        search.add(ite);
                                      }
                                    }
                                    items = search;
                                  }
                                  setState(() {});
                                  set(() {});
                                },
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                                  hintText: "Start Typing...",
                                  hintStyle: TextStyle(
                                    fontSize: 16,
                                  ),
                                  fillColor: Colors.grey.withOpacity(0.1),
                                  filled: true,
                                  suffixIcon: const Icon(Icons.search),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ),
                                  ),
                                ),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: items.map((e) {
                                  return ListTile(
                                    onTap: () {
                                      Navigator.pop(context);
                                      setState(() {
                                        if (widget.updateValue) {
                                          _value = e;
                                        }
                                        widget.onValueChange(e);
                                        print(_value);
                                      });
                                      setState(() {});
                                    },
                                    dense: true,
                                    title: Text(
                                      e,
                                      textAlign: TextAlign.start,
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      )),
                ),
              );
            },
          );
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  widget.heading == ""
                      ? const SizedBox.shrink()
                      : Text(
                          widget.heading,
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.normal,
                            fontSize: widget.items.isEmpty
                                ? 14
                                : _value == "" && widget.value == ""
                                    ? 14
                                    : 12,
                          ),
                        ),
                  _value == "" && (widget.value == "" || widget.value == "null")
                      ? const SizedBox.shrink()
                      // : widget.items.isEmpty
                      //     ? const SizedBox.shrink()
                      : Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Text(
                            _value.isEmpty ? widget.value : _value,
                            overflow: TextOverflow.fade,
                            maxLines: 1,
                            softWrap: false,
                            // overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: Colors.grey,
            )
          ],
        ),
      ),
    );
  }
}
