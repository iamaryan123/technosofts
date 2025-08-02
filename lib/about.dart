// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:technosofts/TeamMembers/team_members.dart';
import 'package:technosofts/about/company_history.dart';
import 'package:technosofts/about/privacy_policy.dart';
import 'package:technosofts/about/process.dart';
import 'package:technosofts/aboutme.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/payment_details.dart';
import 'package:technosofts/utils/statusbar_manager.dart';
import 'package:technosofts/widgets/about_item.dart';

class About extends StatelessWidget {
  About({Key? key}) : super(key: key);

  List _items = [
    {"title": "CEO", "icon": Icons.person, "screen": About_ME()},
    {"title": "Company History", "icon": Icons.history, "screen": CompanyHistory()},
    {"title": "Our Team", "icon": Icons.group, "screen": TeamMembers()},
    {"title": "Process", "icon": Icons.follow_the_signs, "screen": Process()},
    {"title": "Payment Methods", "icon": Icons.payment, "screen": Payment_details()},
    {"title": "Privacy Policy", "icon": Icons.privacy_tip_rounded, "screen": PrivacyPolicy()},
  ];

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
      body: Column(
        children: [
          SizedBox(height: 30),
          Text("About", style: TextStyle(color: Colors.black.withOpacity(0.5), fontSize: 20, fontWeight: FontWeight.bold)),
          Text("TechnoSofts", style: TextStyle(color: gradientStartColor, fontSize: 30, fontWeight: FontWeight.bold)),
          SizedBox(height: 50),
          Expanded(
            child: ListView.separated(
              itemBuilder: (con, index) {
                final item = _items[index];
                return AboutItem(
                  text: item["title"],
                  icon: item["icon"],
                  onPress: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => item["screen"],
                      ),
                    );
                  },
                );
              },
              separatorBuilder: (con, index) => Divider(),
              itemCount: _items.length,
            ),
          ),
        ],
      ),
    );
  }
}
