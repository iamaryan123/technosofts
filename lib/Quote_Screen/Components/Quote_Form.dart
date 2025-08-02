// ignore_for_file: unused_local_variable, deprecated_member_use, unused_element

// import 'package:email_launcher/email_launcher.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/snakbar.dart';
import 'package:technosofts/widgets/custom_button.dart';
import 'package:technosofts/widgets/custom_datepicker.dart';
import 'package:technosofts/widgets/custom_dialog.dart';
import 'package:technosofts/widgets/custom_dropdown_button.dart';
import 'package:technosofts/widgets/custom_text_field.dart';

import '../../mail/email_js.dart';
import '../../utils/statusbar_manager.dart';

class QuoteForm extends StatefulWidget {
  @override
  _QuoteFormState createState() => _QuoteFormState();
}

class _QuoteFormState extends State<QuoteForm> {
  DateTime? _selectedDate;
  int _contentButton = 1;
  int _resolutionButton = 1;

  final RegExp emailValidatorRegExp =
      RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");

  TextEditingController _psdTextEditingController = TextEditingController();

  TextEditingController _pddTextEditingController = TextEditingController();

  TextEditingController _prdTextEditingController = TextEditingController();

  TextEditingController _pedTextEditingController = TextEditingController();

  TextEditingController _logoNameTextEditingController =
      TextEditingController();

  TextEditingController _companyTaglineTextEditingController =
      TextEditingController();

  TextEditingController _telephoneNumberTextEditingController =
      TextEditingController();

  TextEditingController _domainNameTextEditingController =
      TextEditingController();

  TextEditingController _contentTextEditingController = TextEditingController();

  TextEditingController _providingPhotosTextEditingController =
      TextEditingController();

  TextEditingController _companyNameTextEditingController =
      TextEditingController();

  TextEditingController _companyAddressTextEditingController =
      TextEditingController();

  TextEditingController _numberTextEditingController = TextEditingController();

  TextEditingController _cityTextEditingController = TextEditingController();

  TextEditingController _zipCodeTextEditingController = TextEditingController();

  TextEditingController _stateTextEditingController = TextEditingController();

  TextEditingController _emailTextEditingController = TextEditingController();

  TextEditingController _projectIdeaTextEditingController =
      TextEditingController();

  TextEditingController _featuresTextEditingController =
      TextEditingController();

  TextEditingController _sample1LinkTextEditingController =
      TextEditingController();

  TextEditingController _sample2LinkTextEditingController =
      TextEditingController();

  TextEditingController _fbLinkTextEditingController = TextEditingController();

  TextEditingController _instaLinkTextEditingController =
      TextEditingController();

  TextEditingController _twitterLinkTextEditingController =
      TextEditingController();

  TextEditingController _linkedinLinkTextEditingController =
      TextEditingController();

  TextEditingController _youtubeLinkTextEditingController =
      TextEditingController();

  TextEditingController _pinterestLinkTextEditingController =
      TextEditingController();

  TextEditingController _otherPagesLinkTextEditingController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();
  List<bool> checked = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false
  ];

  String? selectedSalutation;
  String? _selectedLocation;
  bool _validate = false;

  @override
  void dispose() {
    _companyNameTextEditingController.dispose();
    _companyAddressTextEditingController.dispose();
    _numberTextEditingController.dispose();
    _cityTextEditingController.dispose();
    _zipCodeTextEditingController.dispose();
    _stateTextEditingController.dispose();
    _emailTextEditingController.dispose();
    super.dispose();
  }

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
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            Text("Questionnaire",
                style: TextStyle(
                    color: gradientStartColor,
                    fontSize: 30,
                    fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    Form(
                      key: _formKey,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10),
                            Text(
                              "Business Information",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: gradientStartColor),
                            ),
                            SizedBox(height: 10),
                            CustomTextField(
                              controller: _companyNameTextEditingController,
                              heading: "Company/Individual Name",
                              validator: (text) {
                                if (text == null || text.isEmpty) {
                                  return 'Name is Required*';
                                } else if (RegExp(
                                        r'[!@#<>?":_`~;[\]\\|=+)(*&^%0-9-]')
                                    .hasMatch(text)) {
                                  return 'invalid name';
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 10),
                            CustomTextField(
                              controller: _companyAddressTextEditingController,
                              heading: "Company/Individual Address",
                            ),

                            SizedBox(height: 10),
                            CustomTextField(
                              controller: _cityTextEditingController,
                              heading: "City",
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
                              heading: "Please fill in your country",
                            ),

                            SizedBox(height: 10),
                            CustomTextField(
                              controller: _emailTextEditingController,
                              heading: "Email",
                              validator: (text) {
                                if (text == null || text.isEmpty) {
                                  return 'Email is Required*';
                                } else if (!emailValidatorRegExp
                                    .hasMatch(text)) {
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
                                  errorText: _validate
                                      ? 'Value Can\'t Be Empty'
                                      : null,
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
                              controller: _telephoneNumberTextEditingController,
                              keyboardType: TextInputType.phone,
                              heading: "Telephone Number",
                              validator: (text) {
                                if (text == null || text.isEmpty) {
                                  return 'Number is Required*';
                                } else if (text.length < 8) {
                                  return 'Invalid Telephone';
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 10),

                            CustomTextField(
                              controller: _domainNameTextEditingController,
                              heading: "Domain Name",
                            ),

                            SizedBox(height: 10),

                            CustomTextField(
                              controller: _logoNameTextEditingController,
                              heading: "Logo Name",
                            ),

                            SizedBox(height: 10),

                            CustomTextField(
                              controller: _companyTaglineTextEditingController,
                              heading: "Company/Individual Tagline",
                            ),

                            SizedBox(height: 10),

                            CustomTextField(
                              maxLines: 5,
                              borderRadius: 20,
                              controller: _projectIdeaTextEditingController,
                              heading: "Describe Project Idea",
                            ),

                            SizedBox(height: 10),

                            CustomTextField(
                              maxLines: 5,
                              borderRadius: 20,
                              controller: _featuresTextEditingController,
                              heading: "Features/Functionality do you want?",
                            ),

                            SizedBox(height: 40),
                            Text(
                              "Which type of service do you want?",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: gradientStartColor),
                            ),
                            SizedBox(height: 10),
                            Column(
                              children: values.keys.map((String key) {
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        key,
                                        style: TextStyle(
                                            color: Colors.black, fontSize: 14),
                                      ),
                                    ),
                                    Checkbox(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      value: values[key],
                                      onChanged: (v) {
                                        setState(() {
                                          values[key] = v!;
                                        });
                                      },
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),

                            SizedBox(height: 20),
                            Text(
                              "If you have sample software/website URL links",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: gradientStartColor),
                            ),
                            SizedBox(height: 10),
                            // Sample Link
                            CustomTextField(
                              controller: _sample1LinkTextEditingController,
                              heading: "Sample Link 1",
                            ),

                            SizedBox(height: 10),

                            CustomTextField(
                              controller: _sample2LinkTextEditingController,
                              heading: "Sample Link 2",
                            ),

                            SizedBox(height: 40),
                            Text(
                              "If you already have social media account links?",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: gradientStartColor),
                            ),
                            SizedBox(height: 10),

                            Row(
                              children: [
                                Expanded(
                                  child: CustomTextField(
                                    borderRadius: 20,
                                    controller: _fbLinkTextEditingController,
                                    heading: "Facebook",
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: CustomTextField(
                                    borderRadius: 20,
                                    controller: _instaLinkTextEditingController,
                                    heading: "Instagram",
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomTextField(
                                    borderRadius: 20,
                                    controller:
                                        _twitterLinkTextEditingController,
                                    heading: "Twitter",
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: CustomTextField(
                                    borderRadius: 20,
                                    controller:
                                        _linkedinLinkTextEditingController,
                                    heading: "Linkedin",
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomTextField(
                                    borderRadius: 20,
                                    controller:
                                        _youtubeLinkTextEditingController,
                                    heading: "Youtube",
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: CustomTextField(
                                    borderRadius: 20,
                                    controller:
                                        _pinterestLinkTextEditingController,
                                    heading: "Pinterest",
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 40),

                            Text(
                              "At minimum , we would like to have these type of pages as part of our site check all that?",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: gradientStartColor),
                            ),

                            SizedBox(height: 10),

                            Column(
                              children: pages.keys.map((String key) {
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        key,
                                        style: TextStyle(
                                            color: Colors.black, fontSize: 14),
                                      ),
                                    ),
                                    Checkbox(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      value: pages[key],
                                      onChanged: (v) {
                                        setState(() {
                                          pages[key] = v!;
                                        });
                                      },
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),

                            SizedBox(height: 10),
                            CustomTextField(
                              borderRadius: 20,
                              controller: _otherPagesLinkTextEditingController,
                              heading: "Other Pages",
                            ),

                            SizedBox(height: 40),

                            Text(
                              "Do you currently have content that you want to use?",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: gradientStartColor),
                            ),

                            SizedBox(height: 10),
                            Column(
                              children: <Widget>[
                                _contentRadioButton(
                                  title: "Yes",
                                  value: 0,
                                  onChanged: (newValue) =>
                                      setState(() => _contentButton = newValue),
                                ),
                                _contentRadioButton(
                                  title: "No",
                                  value: 1,
                                  onChanged: (newValue) =>
                                      setState(() => _contentButton = newValue),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            CustomTextField(
                              borderRadius: 20,
                              controller: _contentTextEditingController,
                              heading:
                                  "If no, Who will providing the contact? OR I want company to provide us content?",
                            ),

                            SizedBox(height: 40),
                            Text(
                              "Do you have high resolution photos that you want to incorporate into your website?",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: gradientStartColor),
                            ),
                            SizedBox(height: 10),
                            Column(
                              children: <Widget>[
                                _resolutionRadioButton(
                                  title: "Yes",
                                  value: 0,
                                  onChanged: (newValue) => setState(
                                      () => _resolutionButton = newValue),
                                ),
                                _resolutionRadioButton(
                                  title: "No",
                                  value: 1,
                                  onChanged: (newValue) => setState(
                                      () => _resolutionButton = newValue),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            CustomTextField(
                              borderRadius: 20,
                              controller: _providingPhotosTextEditingController,
                              heading:
                                  "If no, who will be providing photos? OR I want company to provide us content?",
                            ),

                            SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomDatePicker(
                                    heading:
                                        "Preferred deadline for completing the project?",
                                    onValueChange: (val, date) {
                                      _pddTextEditingController.text = val;
                                    },
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: CustomDatePicker(
                                    heading: "Project Starting Date",
                                    onValueChange: (val, date) {
                                      _psdTextEditingController.text = val;
                                    },
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomDatePicker(
                                    heading: "Review Date",
                                    onValueChange: (val, date) {
                                      _prdTextEditingController.text = val;
                                    },
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: CustomDatePicker(
                                    heading: "Completing Date",
                                    onValueChange: (val, date) {
                                      _pedTextEditingController.text = val;
                                    },
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 25),

                            CustomButton(
                              onPress: () {
                                if (_formKey.currentState!.validate()) {
                                  _launchEmail();
                                }
                              },
                              text: "Continue",
                            ),
                            SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
  }

  void _launchEmail() async {
    String body =
        "Company / Individual Name: ${_companyNameTextEditingController.text} \n\n"
        "Company / Individual Address: ${_companyAddressTextEditingController.text} \n\n"
        "City: ${_cityTextEditingController.text} \n\n"
        "Country: $_selectedLocation \n\n"
        "Company / Individual Email : ${_emailTextEditingController.text} \n\n"
        "Mobile Number : ${_numberTextEditingController.text} \n\n"
        "Telephone Number : ${_telephoneNumberTextEditingController.text} \n\n"
        "domain name : ${_domainNameTextEditingController.text} \n\n"
        "Logo Name : ${_logoNameTextEditingController.text} \n\n"
        "company / organization tagline : ${_companyTaglineTextEditingController.text} \n\n"
        "project idea in few sentence : ${_projectIdeaTextEditingController.text} \n\n"
        "type of features & functionalities do you want in your project : ${_featuresTextEditingController.text} \n\n"
        "Which type of services do you want? : $values \n\n"
        "Sample Link One: ${_sample1LinkTextEditingController.text} \n\n"
        "Sample Link Two: ${_sample2LinkTextEditingController.text} \n\n"
        "Facebook Link: ${_fbLinkTextEditingController.text} \n\n"
        "Instagram Link: ${_instaLinkTextEditingController.text} \n\n"
        "Twitter Link: ${_twitterLinkTextEditingController.text} \n\n"
        "Linkedin Link: ${_linkedinLinkTextEditingController.text} \n\n"
        "Youtube Link: ${_youtubeLinkTextEditingController.text} \n\n"
        "Pinterest Link: ${_pinterestLinkTextEditingController.text} \n\n"
        "At minimum , we would like to have these type of pages as part of our site check all that?: $pages \n\n"
        "Other Pages: ${_otherPagesLinkTextEditingController.text} \n\n"
        "Do you currently have content that you want to use?: $_contentButton \n\n"
        "If no, Who will providing the contact? OR I want company to provide us content?: ${_contentTextEditingController.text} \n\n"
        "Do you have high resolution photos that you want to incorporate into your website?: $_resolutionButton \n\n"
        "If no, who will be providing photos? OR I want company to provide us content?: ${_providingPhotosTextEditingController.text} \n\n"
        "What is your prefered deadline for completing the project?: ${_pddTextEditingController.text} \n\n"
        "Project starting date: ${_psdTextEditingController.text} \n\n"
        "Review Date: ${_prdTextEditingController.text} \n\n"
        "Completing Date: ${_pedTextEditingController.text} \n\n";

    CustomDialog.instance.customDialogBuilder(context,
        child: CircularProgressIndicator(),
        isDismissible: false,
        closeButton: false);

    final res = await EmailJS.instance.sendMail(
      subject: "Questionnaire",
      fromName: "",
      message: body,
      toMail: "technosofts.network@gmail.com",
    );
    if (res) {
      Navigator.pop(context);
      CustomWidgets.buildSucessSnackbar(context, "Email Send Successfully!");
      Navigator.pop(context);
      Navigator.pop(context);
    } else {
      CustomWidgets.buildErrorSnackbar(
          context, "Ops! Something went wrong try again");
      Navigator.pop(context);
    }
    // List<String> to = "technosofts.network@gmail.com".split(',');
    // String subject = "Questionnaire";

    // Email email = Email(to: to, subject: subject, body: body);
    // await EmailLauncher.launch(email);
  }

  _selectPSDate(BuildContext context) async {
    DateTime? newSelectedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate != null ? _selectedDate! : DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2040),
    );

    if (newSelectedDate != null) {
      _selectedDate = newSelectedDate;
      _psdTextEditingController
        ..text = DateFormat.yMMMd().format(_selectedDate!)
        ..selection = TextSelection.fromPosition(TextPosition(
            offset: _psdTextEditingController.text.length,
            affinity: TextAffinity.upstream));
    }
  }

  _selectPPDate(BuildContext context) async {
    DateTime? newSelectedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate != null ? _selectedDate! : DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2040),
    );

    if (newSelectedDate != null) {
      _selectedDate = newSelectedDate;
      _pddTextEditingController
        ..text = DateFormat.yMMMd().format(_selectedDate!)
        ..selection = TextSelection.fromPosition(TextPosition(
            offset: _pddTextEditingController.text.length,
            affinity: TextAffinity.upstream));
    }
  }

  _selectPRDate(BuildContext context) async {
    DateTime? newSelectedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate != null ? _selectedDate! : DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2040),
    );

    if (newSelectedDate != null) {
      _selectedDate = newSelectedDate;
      _prdTextEditingController
        ..text = DateFormat.yMMMd().format(_selectedDate!)
        ..selection = TextSelection.fromPosition(TextPosition(
            offset: _prdTextEditingController.text.length,
            affinity: TextAffinity.upstream));
    }
  }

  _selectPEDate(BuildContext context) async {
    DateTime? newSelectedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate != null ? _selectedDate! : DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2040),
    );

    if (newSelectedDate != null) {
      _selectedDate = newSelectedDate;
      _pedTextEditingController
        ..text = DateFormat.yMMMd().format(_selectedDate!)
        ..selection = TextSelection.fromPosition(TextPosition(
            offset: _pedTextEditingController.text.length,
            affinity: TextAffinity.upstream));
    }
  }

  Widget _contentRadioButton(
      {required String title,
      required int value,
      required Function onChanged}) {
    return RadioListTile(
      contentPadding: EdgeInsets.zero,
      visualDensity: VisualDensity(vertical: -4),
      activeColor: gradientStartColor,
      value: value,
      groupValue: _contentButton,
      onChanged: (index) {
        setState(() {
          _contentButton = index as int;
        });
      },
      title: Text(title),
    );
  }

  Widget _resolutionRadioButton(
      {required String title,
      required int value,
      required Function onChanged}) {
    return RadioListTile(
      contentPadding: EdgeInsets.zero,
      visualDensity: VisualDensity(vertical: -4),
      value: value,
      groupValue: _resolutionButton,
      onChanged: (index) {
        setState(() {
          _resolutionButton = index as int;
        });
      },
      title: Text(title),
    );
  }

  /*-------------------------------------------------------------------List Of Services-------------------------------------------------------------------------*/
  Map<String, bool> values = {
    'Website Development': false,
    'Online Buying & Selling Website': false,
    'Social Media Marketing': false,
    'SEO Optimization': false,
    'Google Ads': false,
    'Android Application': false,
    'IOS Application': false,
    'Graphics Designing': false,
    'Video Making': false,
    'PDF Catalogue': false,
    'Domain & Hosting': false,
    'Accounting Software': false,
    'School/College Management Software': false,
    'Medical Store Software': false,
    'Hospital Management Software': false,
  };

  /*-------------------------------------------------------------------List type of pages-------------------------------------------------------------------------*/
  Map<String, bool> pages = {
    'Home': false,
    'Staff': false,
    'FAQ’s': false,
    'About': false,
    'Board of Directors': false,
    'Contact': false,
    'Form': false,
    'Privacy Policy': false,
    'Others': false,
  };

  /*-------------------------------------------------------------------List Of Countries-------------------------------------------------------------------------*/
  List<String> _locations = [
    "United States",
    "Canada",
    "Afghanistan",
    "Albania",
    "Algeria",
    "American Samoa",
    "Andorra",
    "Angola",
    "Anguilla",
    "Antarctica",
    "Antigua and/or Barbuda",
    "Argentina",
    "Armenia",
    "Aruba",
    "Australia",
    "Austria",
    "Azerbaijan",
    "Bahamas",
    "Bahrain",
    "Bangladesh",
    "Barbados",
    "Belarus",
    "Belgium",
    "Belize",
    "Benin",
    "Bermuda",
    "Bhutan",
    "Bolivia",
    "Bosnia and Herzegovina",
    "Botswana",
    "Bouvet Island",
    "Brazil",
    "British Indian Ocean Territory",
    "Brunei Darussalam",
    "Bulgaria",
    "Burkina Faso",
    "Burundi",
    "Cambodia",
    "Cameroon",
    "Cape Verde",
    "Cayman Islands",
    "Central African Republic",
    "Chad",
    "Chile",
    "China",
    "Christmas Island",
    "Cocos (Keeling) Islands",
    "Colombia",
    "Comoros",
    "Congo",
    "Cook Islands",
    "Costa Rica",
    "Croatia (Hrvatska)",
    "Cuba",
    "Cyprus",
    "Czech Republic",
    "Denmark",
    "Djibouti",
    "Dominica",
    "Dominican Republic",
    "East Timor",
    "Ecudaor",
    "Egypt",
    "El Salvador",
    "Equatorial Guinea",
    "Eritrea",
    "Estonia",
    "Ethiopia",
    "Falkland Islands (Malvinas)",
    "Faroe Islands",
    "Fiji",
    "Finland",
    "France",
    "France, Metropolitan",
    "French Guiana",
    "French Polynesia",
    "French Southern Territories",
    "Gabon",
    "Gambia",
    "Georgia",
    "Germany",
    "Ghana",
    "Gibraltar",
    "Greece",
    "Greenland",
    "Grenada",
    "Guadeloupe",
    "Guam",
    "Guatemala",
    "Guinea",
    "Guinea-Bissau",
    "Guyana",
    "Haiti",
    "Heard and Mc Donald Islands",
    "Honduras",
    "Hong Kong",
    "Hungary",
    "Iceland",
    "India",
    "Indonesia",
    "Iran (Islamic Republic of)",
    "Iraq",
    "Ireland",
    "Israel",
    "Italy",
    "Ivory Coast",
    "Jamaica",
    "Japan",
    "Jordan",
    "Kazakhstan",
    "Kenya",
    "Kiribati",
    "Korea, Democratic People's Republic of",
    "Korea, Republic of",
    "Kosovo",
    "Kuwait",
    "Kyrgyzstan",
    "Lao People's Democratic Republic",
    "Latvia",
    "Lebanon",
    "Lesotho",
    "Liberia",
    "Libyan Arab Jamahiriya",
    "Liechtenstein",
    "Lithuania",
    "Luxembourg",
    "Macau",
    "Macedonia",
    "Madagascar",
    "Malawi",
    "Malaysia",
    "Maldives",
    "Mali",
    "Malta",
    "Marshall Islands",
    "Martinique",
    "Mauritania",
    "Mauritius",
    "Mayotte",
    "Mexico",
    "Micronesia, Federated States of",
    "Moldova, Republic of",
    "Monaco",
    "Mongolia",
    "Montserrat",
    "Morocco",
    "Mozambique",
    "Myanmar",
    "Namibia",
    "Nauru",
    "Nepal",
    "Netherlands",
    "Netherlands Antilles",
    "New Caledonia",
    "New Zealand",
    "Nicaragua",
    "Niger",
    "Nigeria",
    "Niue",
    "Norfork Island",
    "Northern Mariana Islands",
    "Norway",
    "Oman",
    "Pakistan",
    "Palau",
    "Panama",
    "Papua New Guinea",
    "Paraguay",
    "Peru",
    "Philippines",
    "Pitcairn",
    "Poland",
    "Portugal",
    "Puerto Rico",
    "Qatar",
    "Reunion",
    "Romania",
    "Russian Federation",
    "Rwanda",
    "Saint Kitts and Nevis",
    "Saint Lucia",
    "Saint Vincent and the Grenadines",
    "Samoa",
    "San Marino",
    "Sao Tome and Principe",
    "Saudi Arabia",
    "Senegal",
    "Seychelles",
    "Sierra Leone",
    "Singapore",
    "Slovakia",
    "Slovenia",
    "Solomon Islands",
    "Somalia",
    "South Africa",
    "South Georgia South Sandwich Islands",
    "South Sudan",
    "Spain",
    "Sri Lanka",
    "St. Helena",
    "St. Pierre and Miquelon",
    "Sudan",
    "Suriname",
    "Svalbarn and Jan Mayen Islands",
    "Swaziland",
    "Sweden",
    "Switzerland",
    "Syrian Arab Republic",
    "Taiwan",
    "Tajikistan",
    "Tanzania, United Republic of",
    "Thailand",
    "Togo",
    "Tokelau",
    "Tonga",
    "Trinidad and Tobago",
    "Tunisia",
    "Turkey",
    "Turkmenistan",
    "Turks and Caicos Islands",
    "Tuvalu",
    "Uganda",
    "Ukraine",
    "United Arab Emirates",
    "United Kingdom",
    "United States minor outlying islands",
    "Uruguay",
    "Uzbekistan",
    "Vanuatu",
    "Vatican City State",
    "Venezuela",
    "Vietnam",
    "Virigan Islands (British)",
    "Virgin Islands (U.S.)",
    "Wallis and Futuna Islands",
    "Western Sahara",
    "Yemen",
    "Yugoslavia",
    "Zaire",
    "Zambia",
    "Zimbabwe"
  ];
}

class AlwaysDisabledFocusNode extends FocusNode {
  @override
  bool get hasFocus => false;
}
