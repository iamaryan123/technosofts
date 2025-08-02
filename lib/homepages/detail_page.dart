import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:technosofts/homepages/model/data.dart';
import 'package:technosofts/widgets/custom_button.dart';
import '../constants.dart';
import '../contact_us/contact_us_screen.dart';

class DetailPage extends StatelessWidget {
  final TechnoInfo? technoitem;

  const DetailPage({Key? key, this.technoitem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark, // transparent status bar
      ),
    );

    return Scaffold(
      body: Stack(
        children: <Widget>[
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // SizedBox(height: 400),
                    Hero(
                      tag: technoitem!.position,
                      child: Container(
                        height: 50.h,
                        child: Image.asset(
                          technoitem!.image,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            child: Text(
                              technoitem!.name,
                              style: TextStyle(
                                fontFamily: 'Avenir',
                                fontSize: 28,
                                color: gradientStartColor,
                                fontWeight: FontWeight.w900,
                              ),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Divider(color: Colors.black38),
                          SizedBox(height: 30),
                          Text(
                            technoitem!.secondDescription,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontFamily: 'Avenir',
                              fontSize: 16,
                              color: contentTextColor,
                            ),
                          ),
                          SizedBox(height: 30),
                          CustomButton(
                            text: "Send Quote",
                            onPress: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ContactUsScreen(
                                    title: "Enquery Quote",
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
          ),
        ],
      ),
    );
  }
}
