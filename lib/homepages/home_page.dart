// ignore_for_file: unused_local_variable, unused_field, unnecessary_brace_in_string_interps, unused_element

import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:marquee_widget/marquee_widget.dart';
import 'package:sizer/sizer.dart';
import 'package:technosofts/about.dart';
import 'package:technosofts/careers/career.dart';
import 'package:technosofts/contact.dart';
import 'package:technosofts/homepages/detail_page.dart';
import 'package:technosofts/homepages/technology_list.dart';
import 'package:technosofts/portfolio/portfoliopage.dart';
import 'package:technosofts/technohost/technohost.dart';
import 'package:technosofts/widgets/techno_item.dart';
import 'package:technosofts/widgets/technology_item.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants.dart';

import 'model/data.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void>? _launched;
  Future<void> _launchInBrowser(String url) async {
    if (!await launch(
      url,
      forceSafariVC: false,
      forceWebView: false,
      headers: <String, String>{'my_header_key': 'my_header_value'},
    )) {
      throw 'Could not launch $url';
    }
  }

  ScrollController _controller = ScrollController();

  _animateTechnologies() {
    // _controller.
  }

  bool autoPlay = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [backgroundStartColor, backgroundStartColor],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.3, 0.7])),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(height: 10),
                        Image.asset(
                          "assets/logo/technosofts.png",
                          width: MediaQuery.of(context).size.width * 0.6,
                        ),
                        // FittedBox(
                        //   fit: BoxFit.cover,
                        //   child: Text(
                        //     'TechnoSofts',
                        //     style: TextStyle(
                        //       fontFamily: 'Avenir',
                        //       fontSize: 24.sp,
                        //       color: gradientStartColor,
                        //       fontWeight: FontWeight.w900,
                        //     ),
                        //     textAlign: TextAlign.left,
                        //   ),
                        // ),
                        // FittedBox(
                        //   fit: BoxFit.cover,
                        //   child: Text(
                        //     'Software Development House',
                        //     style: TextStyle(
                        //       fontFamily: 'Avenir',
                        //       fontSize: 12.sp,
                        //       color: Colors.black.withOpacity(0.5),
                        //       fontWeight: FontWeight.w500,
                        //     ),
                        //     textAlign: TextAlign.left,
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                  Container(
                    // color: Colors.black,
                    height: 45.h,
                    width: MediaQuery.of(context).size.width,
                    // padding: const EdgeInsets.only(left: 32),
                    child: Swiper(
                      itemCount: technoitem.length,
                      itemWidth: 80.w,
                      itemHeight: 35.h,
                      autoplay: autoPlay,
                      autoplayDelay: 3000,
                      layout: SwiperLayout.STACK,
                      pagination: SwiperPagination(
                        builder: DotSwiperPaginationBuilder(
                            activeSize: 7,
                            space: 3,
                            color: Colors.black.withOpacity(0.1),
                            activeColor: gradientStartColor,
                            size: 5),
                      ),
                      itemBuilder: (context, index) {
                        final item = technoitem[index];

                        return GestureDetector(
                          onLongPress: () {
                            setState(() {
                              autoPlay = false;
                            });
                          },
                          onLongPressEnd: (val) {
                            setState(() {
                              autoPlay = true;
                            });
                          },

                          // borderRadius: BorderRadius.circular(30),
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (context, a, b) => DetailPage(
                                  technoitem: technoitem[index],
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 30),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 30,
                                  color: Colors.black.withOpacity(0.1),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 30),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Hero(
                                        tag: technoitem[index].position,
                                        child: Container(
                                          clipBehavior: Clip.antiAlias,
                                          width: 100,
                                          height: 100,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(0),
                                              boxShadow: [
                                                BoxShadow(
                                                    blurRadius: 20,
                                                    color: Colors.black
                                                        .withOpacity(0.0))
                                              ]),
                                          child: Image.asset(
                                            technoitem[index].iconImage,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        item.position.toString(),
                                        style: TextStyle(
                                            color:
                                                Colors.black.withOpacity(0.2),
                                            fontSize: 48.sp,
                                            fontWeight: FontWeight.w900),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 30),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.name,
                                          textScaleFactor: 1,
                                          style: TextStyle(
                                              color: gradientStartColor,
                                              fontSize: 20,
                                              fontWeight: FontWeight.w900),
                                        ),
                                        SizedBox(
                                          height: 5,
                                        ),
                                        Expanded(
                                          child: Text(
                                            item.description,
                                            softWrap: true,
                                            // maxLines: 4,
                                            // textAlign: TextAlign.justify,
                                            overflow: TextOverflow.fade,
                                            style: TextStyle(
                                                color: Colors.black
                                                    .withOpacity(0.3),
                                                fontSize: 15),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Technologies we use:",
                            style: TextStyle(
                              fontSize: 17,
                            ),
                          ),
                          SizedBox(height: 5),
                          Marquee(
                            autoRepeat: true,
                            backDuration: Duration(seconds: 30),
                            animationDuration: Duration(seconds: 30),
                            direction: Axis.horizontal,
                            child: Row(
                              children: technologies.map((e) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 10),
                                  child: TechnologyItem(
                                      image: e.image, text: e.text),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Divider(
                      thickness: 0.7,
                      height: 10,
                      color: Colors.black.withOpacity(0.1),
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SearchDomain()));
                    },
                    contentPadding: EdgeInsets.symmetric(horizontal: 20),
                    leading: Image.asset(
                      "assets/logo/technohost.png",
                      width: 40,
                    ),
                    title: Text(
                      "Buy Domain & Hosting",
                    ),
                    trailing: Icon(Icons.arrow_circle_right,
                        color: gradientStartColor, size: 30),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Divider(
                      thickness: 0.7,
                      height: 10,
                      color: Colors.black.withOpacity(0.1),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // TechnoItem(
                  //   icon: Icons.people,
                  //   text: "Team",
                  //   onPress: () {
                  //     Navigator.push(context, MaterialPageRoute(builder: (context) => TeamMembers()));
                  //   },
                  // ),
                  TechnoItem(
                    icon: Icons.download_rounded,
                    text: 'Cataloge',
                    onPress: () async {
                      // var myurl =
                      //     'https://technosofts.net/wp-content/uploads/2021/04/TechnoSofts-Catalogue-copy.pdf';
                      var myurl =
                          'https://technosofts.net/wp-content/uploads/2021/04/Technosofts-SHorts-Catalog-2024.pdf';
                      _launched = _launchInBrowser(myurl);
                    },
                  ),
                  TechnoItem(
                    icon: Icons.work,
                    text: 'Careers',
                    onPress: () {
                      // var myurl = 'https://technosofts.net/careers/';
                      // _launched = _launchInBrowser(myurl);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Career()));
                    },
                  ),
                  TechnoItem(
                    icon: Icons.image,
                    iconSize: 27,
                    text: 'Portfolio',
                    onPress: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Portfolio_Page()));
                    },
                  ),
                  TechnoItem(
                    icon: Icons.info,
                    text: 'About',
                    onPress: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => About()));
                      // Navigator.push(context, MaterialPageRoute(builder: (context) => About_ME()));
                    },
                  ),
                  TechnoItem(
                    icon: Icons.contact_page_rounded,
                    text: 'Contact',
                    onPress: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Contact()));
                      // Navigator.push(context, MaterialPageRoute(builder: (context) => About_ME()));
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
