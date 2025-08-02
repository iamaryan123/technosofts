import 'package:flutter/material.dart';
// import 'package:email_launcher/email_launcher.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:technosofts/widgets/custom_button.dart';
import 'package:technosofts/widgets/custom_dropdown_button.dart';
import 'package:technosofts/widgets/custom_text_field.dart';

import '../../../constants.dart';
import '../../mail/email_js.dart';
import '../../snakbar.dart';
import '../../utils/statusbar_manager.dart';
import '../../widgets/custom_dialog.dart';

class SendQuery extends StatefulWidget {
  final search;

  const SendQuery({Key? key, this.search}) : super(key: key);

  @override
  _SendQueryState createState() => _SendQueryState();
}

class _SendQueryState extends State<SendQuery> {
  TextEditingController _nameTextEditingController = TextEditingController();

  TextEditingController _emailTextEditingController = TextEditingController();

  TextEditingController _messageTextEditingController = TextEditingController();

  TextEditingController _numberTextEditingController = TextEditingController();

  TextEditingController _domainNameTextEditingController =
      TextEditingController();

  final RegExp emailValidatorRegExp =
      RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");

  bool _validate = false;

  final _formKey = GlobalKey<FormState>();

  String? _selectedLocation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        systemOverlayStyle: statuBarColor(),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: gradientStartColor,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30),
            Text("Send",
                style: TextStyle(
                    color: Colors.black.withOpacity(0.5),
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            Text("Enquery",
                style: TextStyle(
                    color: gradientStartColor,
                    fontSize: 30,
                    fontWeight: FontWeight.bold)),
            SizedBox(height: 50),
            Form(
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 5.0,
                  children: [
                    SizedBox(height: 16),
                    CustomTextField(
                      controller: _nameTextEditingController,
                      heading: "Name",
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Name Required*';
                        } else if (RegExp(r'[!@#<>?":_`~;[\]\\|=+)(*&^%0-9-]')
                            .hasMatch(val)) {
                          return 'invalid name';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: _emailTextEditingController,
                      heading: "Email",
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Email is Required*';
                        } else if (!emailValidatorRegExp.hasMatch(val)) {
                          return 'invalid email';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    Container(
                      alignment: Alignment.bottomCenter,
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: IntlPhoneField(
                        textAlignVertical: TextAlignVertical.bottom,
                        controller: _numberTextEditingController,
                        decoration: InputDecoration(
                          labelText: 'Phone Number',
                          errorText: _validate ? 'Value Can\'t Be Empty' : null,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 2,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 2,
                            ),
                          ),
                          counter: SizedBox.shrink(),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        initialCountryCode: 'PK',
                        onChanged: (phone) {
                          print(phone.completeNumber);
                        },
                      ),
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      enabled: false,
                      controller: _domainNameTextEditingController,
                      heading: 'Domain Name: ${widget.search}',
                    ),
                    SizedBox(height: 10),
                    CustomDropDownButton(
                      value: "",
                      items: _locations,
                      onValueChange: (val) {
                        setState(() {
                          _selectedLocation = val;
                        });
                      },
                      heading: "Hosting Package",
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      heading: "Message",
                      maxLines: 5,
                      borderRadius: 20,
                      controller: _messageTextEditingController,
                      onChange: (val) {
                        if (val.isNotEmpty) {
                          return;
                        } else if (RegExp(r'[!@#<>?":_`~;[\]\\|=+)(*&^%0-9-]')
                            .hasMatch(val)) {
                          return;
                        }
                        return null;
                      },
                      validator: (text) {
                        if (text == null || text.isEmpty) {
                          return 'Message Required*';
                        } else if (RegExp(r'[!@#<>?":_`~;[\]\\|=+)(*&^%0-9-]')
                            .hasMatch(text)) {
                          return 'invalid message';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24),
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
    List<String> to = "info@technohosts.com".split(',');
    String subject = _selectedLocation!;
    String body =
        "Name : ${_nameTextEditingController.text} \n Number : ${_numberTextEditingController.text} \n Domain Name : ${widget.search} \n Message :${_messageTextEditingController.text}";

    CustomDialog.instance.customDialogBuilder(
      context,
      child: CircularProgressIndicator(),
      isDismissible: false,
      closeButton: false,
    );

    final res = await EmailJS.instance.sendMail(
      subject: "Domain Hosting Enquery",
      fromName: _nameTextEditingController.text,
      message: body,
      toMail: "info@technohosts.com",
    );
    if (res) {
      Navigator.pop(context);
      CustomWidgets.buildSucessSnackbar(context, "Email Send Successfully!");
      Navigator.pop(context);
      Navigator.pop(context);
      Navigator.pop(context);
    } else {
      CustomWidgets.buildErrorSnackbar(
          context, "Ops! Something went wrong try again");
      Navigator.pop(context);
    }

    // Email email = Email(to: to, subject: subject, body: body);
    // await EmailLauncher.launch(email);
  }

  List<String> _locations = [
    'Micro Hosting',
    'Mini Hosting',
    'Small Hosting',
    'Master Hosting',
    'Platinum Hosting',
    'Pro Hosting',
    'Shared Hosting',
    'Dedicated Hosting',
    'Special Micro Package',
    'Special Platinum Hosting',
    'Special Pro Hosting',
    'Other',
  ];
}
