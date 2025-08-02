import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants.dart';
import '../portfolio/model/Portfolio.dart';

class PortfolioItem extends StatelessWidget {
  PortfolioInfo portfolioitem;

  PortfolioItem({Key? key, required this.portfolioitem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
            ),
          ],
          // image: DecorationImage(
          //   image: AssetImage(portfolioitem[index].iconImage),
          //   fit: BoxFit.cover,
          //   colorFilter: new ColorFilter.mode(Colors.black.withOpacity(0.13), BlendMode.dstATop),
          // ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 1.h,
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    portfolioitem.name,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: gradientStartColor),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    portfolioitem.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.black.withOpacity(0.5)),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    width: double.maxFinite,
                    child: InkWell(
                      onTap: () {
                        launch(portfolioitem.position);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: gradientStartColor,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Center(
                          child: Text(
                            "Explore",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
