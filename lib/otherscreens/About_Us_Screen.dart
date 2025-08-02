import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 80),
                Text(
                  "TechnoSofts",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                ),
                Text(
                  "Mission",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                ),
                Text(
                  "“Our mission at TechnoSofts is creating and building software with creativity, innovation and imagination.”",
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
                Divider(
                  color: Colors.blue.shade100,
                  thickness: 2.0,
                ),
                Text(
                  "Who we are",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                ),
                Text(
                  "TechnoSofts brings imagination and innovation to small, medium, and large businesses by creating and building Softwares. Our mission at TechnoSofts is creating and building software with creativity, innovation, and imagination.TechnoSofts offer diverse sorts of IT related solutions including Web Design and Development, Web Application Development, Search Engine Optimization, Mobile Application Development, Software Development, and Social Media Marketing. TechnoSofts was set up on 20th November 2017 and maintain its reputation and it is considered as one of the best Software House in Sialkot, Pakistan. Here is, TechnoSofts will do it for you as we are an independent Software Development House located in Pakistan, Dubai, Germany, KSA, and Kuwait.",
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "It is a technology era everyone has mobile phones and internet access. If you are a businessman and you desired to advertise your business on the internet that would help you to grow your business as people from different places would be able to acknowledge it. But the thing is you don’t know how to advertise it on the internet however it’s like an investment that you make for your business. TechnoSofts is one of the best software houses in Sialkot. TechnoSofts is Pakistan Based Software House linked with other countries i.e. Dubai, Germany, KSA, and Kuwait in addition it is still building links with other countries. TechnoSofts handheld a lot of National and Multinational projects.",
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
