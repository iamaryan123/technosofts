// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:technosofts/careers/model/career_model.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/widgets/custom_button.dart';
import 'package:technosofts/widgets/custom_dialog.dart';
import 'package:technosofts/widgets/custom_file_picker.dart';
import 'package:technosofts/widgets/custom_text_field.dart';

import '../utils/statusbar_manager.dart';

class ApplyCareer extends StatefulWidget {
  CareerModel career;

  ApplyCareer({Key? key, required this.career}) : super(key: key);

  @override
  State<ApplyCareer> createState() => _ApplyCareerState();
}

class _ApplyCareerState extends State<ApplyCareer> {
  String name = "";
  String email = "";
  String mobile = "";
  String address = "";
  String resume = "";
  String message = "";

  final _formKey = GlobalKey<FormState>();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            systemOverlayStyle: statuBarColor(),
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: IconThemeData(
              color: gradientStartColor,
            ),
          ),
          body: Container(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  Text("Fill out",
                      style: TextStyle(
                          color: Colors.black.withOpacity(0.5),
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                  Text("Job Form",
                      style: TextStyle(
                          color: gradientStartColor,
                          fontSize: 30,
                          fontWeight: FontWeight.bold)),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            SizedBox(height: 40),
                            CustomTextField(
                              requiredField: true,
                              onChange: (val) {
                                name = val;
                              },
                              heading: "Name",
                            ),
                            SizedBox(height: 10),
                            CustomTextField(
                              onChange: (val) {
                                email = val;
                              },
                              requiredField: true,
                              heading: "Email",
                            ),
                            SizedBox(height: 10),
                            CustomTextField(
                              keyboardType: TextInputType.phone,
                              onChange: (val) {
                                mobile = val;
                              },
                              requiredField: true,
                              heading: "Mobile Number",
                            ),
                            SizedBox(height: 10),
                            CustomTextField(
                              onChange: (val) {
                                address = val;
                              },
                              requiredField: true,
                              heading: "Address",
                            ),
                            SizedBox(height: 10),
                            CustomFilePicker(
                              heading: "CV/Resume",
                              onValueChange: (val) {
                                resume = val;
                              },
                            ),
                            SizedBox(height: 10),
                            CustomTextField(
                              maxLines: 5,
                              borderRadius: 20,
                              onChange: (val) {
                                message = val;
                              },
                              heading: "Leave a Message",
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            CustomButton(
                              text: "Apply",
                              onPress: () async {
                                if (_formKey.currentState!.validate()) {
                                  if (resume.isEmpty) {
                                    await CustomDialog.instance
                                        .customDialogBuilder(
                                      context,
                                      closeButton: true,
                                      heading: "CV/Resume Required*",
                                      onPress: () {
                                        Navigator.pop(context);
                                      },
                                    );
                                    return;
                                  }

                                  setState(() {
                                    loading = true;
                                  });

                                  // CustomDialog.instance.customDialogBuilder(
                                  //   context,
                                  //   child: CircularProgressIndicator(),
                                  //   isDismissible: false,
                                  //   closeButton: false,
                                  // );

                                  // final res = await EmailJS.instance.sendMail(
                                  //   subject: "${widget.career.title} Job",
                                  //   fromName: name,
                                  //   message: "$name has applied for ${widget.career.title} job \n Mobile Number: $mobile \n Email: $email \n Address: $address",
                                  //   toMail: "info@technohosts.com",
                                  // );
                                  // if (res) {
                                  //   Navigator.pop(context);
                                  //   CustomWidgets.buildSucessSnackbar(context, "Email Send Successfully!");
                                  //   Navigator.pop(context);
                                  //   Navigator.pop(context);
                                  // } else {
                                  // CustomWidgets.buildErrorSnackbar(context, "Ops! Something went wrong try again");
                                  //   Navigator.pop(context);
                                  // }

                                  final Email emailModel = Email(
                                    subject: '${widget.career.title} Job',
                                    body:
                                        "$name has applied for ${widget.career.title} job \n Mobile Number: $mobile \n Email: $email \n Address: $address",
                                    recipients: ['jobs@technosofts.net'],
                                    attachmentPaths: [resume],
                                    isHTML: false,
                                  );

                                  await FlutterEmailSender.send(emailModel);

                                  setState(() {
                                    loading = false;
                                  });

                                  Navigator.pop(context);
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        loading
            ? Scaffold(
                backgroundColor: Colors.white.withOpacity(0.7),
                body: Center(
                  child: CircularProgressIndicator(
                    color: gradientStartColor,
                  ),
                ),
              )
            : SizedBox.shrink()
      ],
    );
  }
}
