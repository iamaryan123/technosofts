import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:technosofts/technohost/components/Domain_Result.dart';
import 'package:technosofts/widgets/custom_button.dart';
import 'package:technosofts/widgets/custom_text_field.dart';

import '../../constants.dart';

class SearchDomain extends StatefulWidget {
  @override
  _SearchDomainState createState() => _SearchDomainState();
}

class _SearchDomainState extends State<SearchDomain> {
  FocusNode _focusNode = FocusNode();
  bool show = false;
  bool sendButton = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void initState() {
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        setState(() {
          show = false;
        });
      }
    });
    super.initState();
  }

  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark, // transparent status bar
      ),
    );

    return GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
            body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Image.asset("assets/techno host banner.png"),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 25),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(100),
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 50,
                        height: 50,
                        margin:
                            EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(100),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.arrow_back_sharp,
                          color: gradientStartColor,
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Search Your Perfect Domain Name",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: gradientStartColor),
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    CustomTextField(
                      maxLines: 1,
                      controller: _searchController,
                      focusNode: _focusNode,
                      heading: "Domain.com",
                      onChange: (value) {
                        if (value.length > 0) {
                          setState(() {
                            sendButton = true;
                          });
                        } else {
                          setState(() {
                            sendButton = false;
                          });
                        }
                      },
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    CustomButton(
                      enabled: sendButton,
                      fullWidth: false,
                      text: "Search",
                      onPress: () {
                        var search = _searchController.text;
                        if (search.contains(". ")) {
                          Fluttertoast.showToast(
                              msg: 'please enter a correct domain');
                        } else if (search.contains(".")) {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      DomainResult(search: search)));
                        } else {
                          var searchcom = search + ".com";
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      DomainResult(search: searchcom)));
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        )));
  }
}
