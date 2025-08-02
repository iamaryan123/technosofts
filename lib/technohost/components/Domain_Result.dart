// ignore_for_file: unrelated_type_equality_checks

import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/technohost/components/Send_Query.dart';

class DomainResult extends StatefulWidget {
  final search;

  const DomainResult({Key? key, this.search}) : super(key: key);
  @override
  _DomainResultState createState() => _DomainResultState();
}

class _DomainResultState extends State<DomainResult> {
  Future<dynamic> fetchWpResultPosts() async {
    var connectivityResult = await (Connectivity().checkConnectivity());

    if (connectivityResult != ConnectivityResult.none) {
      final response =
          await http.get(Uri.parse("https://domain-availability.whoisxmlapi.com/api/v1?apiKey=at_SY60bxJlGspE3YvnibEb0IAlYjDNz&domainName=" + widget.search), headers: {"Accept": "application/json"});
      var convertDatatoJson = jsonDecode(response.body);
      return convertDatatoJson;
    } else {
      Fluttertoast.showToast(msg: 'No internet Connection', timeInSecForIosWeb: 5);
      return false;
    }
  }

  Widget button(String text, {Function()? onPress, Color? color}) {
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onPress,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        decoration: BoxDecoration(
          color: color ?? gradientStartColor,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  Widget goBackButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 25),
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          width: 50,
          height: 50,
          margin: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark, // transparent status bar
      ),
    );

    return Scaffold(
      body: FutureBuilder(
        future: fetchWpResultPosts(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Column(
              children: [
                Stack(
                  children: [
                    Image.asset("assets/techno host banner.png"),
                    goBackButton(),
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Builder(builder: (context) {
                  Map wpPost = snapshot.data as Map;
                  if (wpPost['DomainInfo'] != null) {
                    var available = wpPost['DomainInfo']['domainAvailability'];
                    if (available != null) {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: Column(
                              children: [
                                Text(
                                  "${widget.search} is $available",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 18, color: available == 'AVAILABLE' ? gradientStartColor : Colors.redAccent, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                available == 'AVAILABLE'
                                    ? button(
                                        "Send Enquery",
                                        onPress: () {
                                          Navigator.push(context, MaterialPageRoute(builder: (context) => SendQuery(search: widget.search)));
                                        },
                                      )
                                    : button("Not Available", color: Colors.grey),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                  }
                  return Column(
                    children: [
                      Text(
                        "Could Not Find Any result",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      button("Go Back", onPress: () {
                        Navigator.pop(context);
                      })
                    ],
                  );
                })
              ],
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
