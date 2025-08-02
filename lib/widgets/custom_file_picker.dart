// ignore_for_file: must_be_immutable
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
// import 'package:open_file/open_file.dart';

class CustomFilePicker extends StatefulWidget {
  String heading;
  Function(String)? onValueChange;
  String defaultValue;

  CustomFilePicker({Key? key, required this.heading, this.onValueChange, this.defaultValue = ""}) : super(key: key);

  @override
  State<CustomFilePicker> createState() => _FilePickerWidgetState();
}

class _FilePickerWidgetState extends State<CustomFilePicker> {
  String path = "";
  String defaultValue = "";

  Future<File?> pickSingle() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      File file = File(result.files.single.path!);
      return file;
    } else {
      return null;
    }
  }

  @override
  void initState() {
    defaultValue = widget.defaultValue;
    path = defaultValue;
    setState(() {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () async {
        if (path == "") {
          final file = await pickSingle();
          if (file != null) {
            setState(() {
              path = file.path;
            });
            widget.onValueChange!(path);
          }
        } else {
          // OpenFile.open(path);
        }
      },
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.1),
          border: Border.all(
            color: Colors.transparent,
            width: 1.5,
          ),
          borderRadius: const BorderRadius.all(
            Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: path == "" && defaultValue == ""
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        widget.heading,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    Icon(
                      Icons.add,
                      color: Colors.grey,
                    ),
                  ],
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.heading,
                            style: TextStyle(color: Colors.grey),
                          ),
                          SizedBox(
                            height: 3,
                          ),
                          Text(
                            path == "" ? defaultValue.split('/').last : path.split('/').last,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(100),
                      onTap: () {
                        setState(() {
                          path = "";
                          defaultValue = "";
                        });
                        widget.onValueChange!(path);
                      },
                      child: Icon(
                        Icons.close,
                        color: Colors.grey,
                      ),
                    )
                  ],
                ),
        ),
      ),
    );
  }
}
