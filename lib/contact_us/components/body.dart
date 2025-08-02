// import 'package:email_launcher/email_launcher.dart';
import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/widgets/custom_button.dart';
import 'package:technosofts/widgets/custom_dropdown_button.dart';
import 'package:technosofts/widgets/custom_text_field.dart';

import '../../mail/email_js.dart';
import '../../snakbar.dart';
import '../../widgets/custom_dialog.dart';

class Body extends StatefulWidget {
  String title;

  Body({required this.title});

  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  TextEditingController _nameTextEditingController = TextEditingController();
  TextEditingController _emailTextEditingController = TextEditingController();
  TextEditingController _messageTextEditingController = TextEditingController();

  final RegExp emailValidatorRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  bool _validate = false;
  final _formKey = GlobalKey<FormState>();
  String? _selectedLocation;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Text(widget.title, style: TextStyle(color: gradientStartColor, fontSize: 30, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            Form(
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 5.0,
                  children: [
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: _nameTextEditingController,
                      keyboardType: TextInputType.name,
                      heading: "Name",
                      onChange: (text) {
                        if (text.isNotEmpty) {
                          return;
                        } else if (RegExp(r'[!@#<>?":_`~;[\]\\|=+)(*&^%0-9-]').hasMatch(text)) {
                          return;
                        }
                        return null;
                      },
                      validator: (text) {
                        if (text == null || text.isEmpty) {
                          return 'Name Required*';
                        } else if (RegExp(r'[!@#<>?":_`~;[\]\\|=+)(*&^%0-9-]').hasMatch(text)) {
                          return 'invalid name';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: _emailTextEditingController,
                      keyboardType: TextInputType.text,
                      heading: "Email",
                      onChange: (text) {
                        if (text.isNotEmpty) {
                          return;
                        } else if (emailValidatorRegExp.hasMatch(text)) {
                          return;
                        }
                        return null;
                      },
                      validator: (text) {
                        if (text == null || text.isEmpty) {
                          return 'Email Required*';
                        } else if (!emailValidatorRegExp.hasMatch(text)) {
                          return 'invalid email';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    // Container(
                    //   height: 80,
                    //   child: DropdownButtonFormField(
                    //     isExpanded: true,
                    //     decoration: InputDecoration(
                    //       border: OutlineInputBorder(borderRadius: BorderRadius.circular(100)),
                    //       prefixIcon: Icon(Icons.backpack),
                    //       helperText: '* required',
                    //     ),
                    //     hint: Text('Services'),
                    //     // Not necessary for Option 1
                    //     value: _selectedLocation,
                    //     onChanged: (newValue) {
                    //       setState(() {
                    //         _selectedLocation = newValue as String;
                    //       });
                    //     },
                    //     validator: (value) => value == null ? 'Please fill in your service' : null,
                    //     items: _locations.map((location) {
                    //       return DropdownMenuItem(
                    //         child: new Text(location),
                    //         value: location,
                    //       );
                    //     }).toList(),
                    //   ),
                    // ),
                    CustomDropDownButton(
                      value: "",
                      items: _locations,
                      onValueChange: (val) {
                        setState(() {
                          _selectedLocation = val;
                        });
                      },
                      heading: "Departments",
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      maxLines: 5,
                      borderRadius: 20,
                      controller: _messageTextEditingController,
                      keyboardType: TextInputType.text,
                      requiredField: true,
                      heading: "Message",
                    ),
                    SizedBox(height: 20),
                    CustomButton(
                      text: "Continue",
                      onPress: () {
                        if (_formKey.currentState!.validate()) {
                          _launchEmail();
                        }
                      },
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _launchEmail() async {
    List<String> to = "info@technosofts.net".split(',');
    String subject = _selectedLocation!;
    String body = "Name: ${_nameTextEditingController.text} \n Department: $_selectedLocation \n Message: ${_messageTextEditingController.text}";

    CustomDialog.instance.customDialogBuilder(
      context,
      child: CircularProgressIndicator(),
      isDismissible: false,
      closeButton: false,
    );

    final res = await EmailJS.instance.sendMail(
      subject: widget.title,
      fromName: _nameTextEditingController.text,
      message: body,
      toMail: "info@technosofts.net",
    );
    if (res) {
      Navigator.pop(context);
      CustomWidgets.buildSucessSnackbar(context, "Email Send Successfully!");
      Navigator.pop(context);
      Navigator.pop(context);
    } else {
      CustomWidgets.buildErrorSnackbar(context, "Ops! Something went wrong try again");
      Navigator.pop(context);
    }

    // Email email = Email(to: to, subject: subject, body: body);
    // await EmailLauncher.launch(email);
  }

  /*----------------------------------services list--------------------------------------------------*/
  List<String> _locations = [
    'Website Development',
    'E-Commerce Website',
    'Online Buying & Selling Website',
    'Social Media Marketing',
    'SEO Optimization',
    'Google Ads',
    'Android Application',
    'IOS Application',
    'Graphics Designing',
    'Video Making',
    'PDF Catalogue',
    'Domain & Hosting',
    'Accounting Software',
    'School/College ManagementSoftware',
    'Medical Store Software',
    'Hospital Management Software'
  ];
}
