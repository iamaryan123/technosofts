import 'package:flutter/material.dart';
import 'package:technosofts/careers/apply_career.dart';
import 'package:technosofts/careers/career_list.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/widgets/career_item.dart';

import '../utils/statusbar_manager.dart';

class Career extends StatelessWidget {
  const Career({Key? key}) : super(key: key);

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
      body: Container(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Text("TechnoSofts", style: TextStyle(color: Colors.black.withOpacity(0.5), fontSize: 20, fontWeight: FontWeight.bold)),
            Text("Careers", style: TextStyle(color: gradientStartColor, fontSize: 30, fontWeight: FontWeight.bold)),
            SizedBox(height: 40),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                itemBuilder: (context, index) {
                  final item = careers[index];
                  return CareerItem(
                    image: item.image,
                    text: item.title,
                    subTitle: item.description,
                    onPress: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ApplyCareer(career: item),
                        ),
                      );
                    },
                  );
                },
                separatorBuilder: (con, index) => SizedBox(
                  height: 20,
                ),
                itemCount: careers.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
