// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/utils/statusbar_manager.dart';
import 'package:technosofts/widgets/techno_item.dart';
import 'package:url_launcher/url_launcher.dart';

class About_ME extends StatefulWidget {
  const About_ME({Key? key}) : super(key: key);

  @override
  _About_MEState createState() => _About_MEState();
}

class _About_MEState extends State<About_ME> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        systemOverlayStyle: statuBarColor(),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: gradientStartColor,
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(2, 2, 2, 2),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.asset(
                    'assets/AllTeam/2.jpg',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 20),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0, 8, 0, 0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 8, 0, 0),
                              child: Text(
                                'Muhammad Umar',
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, 20),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TechnoItem(
                    icon: Icons.email,
                    text: "Email",
                    onPress: () {
                      launch("mailto:umar@technosofts.net");
                    },
                  ),
                  TechnoItem(
                    icon: Icons.phone,
                    text: "Call",
                    onPress: () {
                      launch("tel://+923038466791");
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Divider(
                thickness: 0.5,
                color: Colors.black.withOpacity(0.1),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Company',
                    style: TextStyle(
                      color: Colors.black.withOpacity(0.5),
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Text(
                    'TechnoSofts',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: gradientStartColor,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    """ Established 26th of Oct, 2018, and located in Sialkot -Pakistan, TechnoSofts has rapidly grown to become one of the industry’s most experienced software development and digital marketing innovators founded by Muhammad Umar Javid. Coming forward, Muhammad Umar Javid a seven-year industry veteran would take TechnoSofts from zero to fifty professional hiring by 2024.\n
With the infusion of his visionary presence in TechnoSofts, he has diversified its offerings to an all-encompassing solution for web and mobile app developments along with high-proficiency digital marketing strategies. His visionary approach and proven skills working across functional teams have been instrumental in driving the company’s rapid growth and success.\n
TechnoSofts With its initial setup technosoft has grown on a global stage with advanced opportunities around the globe under Muhammad Umar Javid. His focus on forming alliances and conceiving cutting-edge products has further established Technosofts’ vision to deliver excellence and forge a successful future in the changing face of technology.\n
Our mission continues to be focused on developing technologies, partnering wisely, and growing responsibly. We are committed to innovative ideas, bold endeavors, and sustainable outcomes that help change the digital world.
 """,
                    // "To me, business is much more than wearing suits and Pleasing Stakeholders. It’s more about focusing on the idea and give your best out of it. Ever since I started working on my idea of this business, I have worked with a diversity of clients locally and globally.Each of us at TechnoSofts is passionate to work on the expectations of our clients and comprehending their issues. To that end, we would like to ask for your continued support to help us serve all our clients.",
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
