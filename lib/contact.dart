// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:technosofts/Quote_Screen/Components/Quote_Form.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/contact_us/contact_us_screen.dart';
import 'package:technosofts/utils/statusbar_manager.dart';
import 'package:technosofts/widgets/contact_item.dart';

class Contact extends StatelessWidget {
  Contact({Key? key}) : super(key: key);

  List _items = [
    {
      "title": "Contact Us",
      "icon": Icons.contact_page,
      "screen": ContactUsScreen(
        title: "Contact us",
      ),
      "content": "Want to ask something? Go ahead and tell us the issue we will get in touch soon!"
    },
    {"title": "Questionnaire", "icon": Icons.question_answer, "screen": QuoteForm(), "content": "Have any queries? Well hop on and submit a form regarding your queries and we will respond shortly!"},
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
          Text("Contact", style: TextStyle(color: Colors.black.withOpacity(0.5), fontSize: 20, fontWeight: FontWeight.bold)),
          Text("TechnoSofts", style: TextStyle(color: gradientStartColor, fontSize: 30, fontWeight: FontWeight.bold)),
          SizedBox(height: 50),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              itemBuilder: (con, index) {
                final item = _items[index];
                return ContactItem(
                  text: item["title"],
                  icon: item["icon"],
                  subTitle: item["content"],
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
              separatorBuilder: (con, index) => SizedBox(
                height: 20,
              ),
              itemCount: _items.length,
            ),
          ),
        ],
      ),
    );
  }
}
