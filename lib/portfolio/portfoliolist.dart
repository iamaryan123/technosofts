// ignore_for_file: camel_case_types, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/portfolio/model/Portfolio.dart';
import 'package:technosofts/widgets/portfolio_item.dart';

class Portfolio_Servcies extends StatefulWidget {
  const Portfolio_Servcies({
    Key? key,
  }) : super(key: key);

  @override
  State<Portfolio_Servcies> createState() => _Portfolio_ServciesState();
}

class _Portfolio_ServciesState extends State<Portfolio_Servcies> {
  late Map<String, List<PortfolioInfo>> groupedPortfolioItems;

  @override
  void initState() {
    super.initState();
    groupedPortfolioItems = groupPortfolioItems(portfolioitem);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 20),
        Text("TechnoSofts",
            style: TextStyle(
                color: Colors.black.withOpacity(0.5),
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        Text("Portfolio",
            style: TextStyle(
                color: gradientStartColor,
                fontSize: 30,
                fontWeight: FontWeight.bold)),
        SizedBox(height: 30),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            itemCount: groupedPortfolioItems.length,
            itemBuilder: (BuildContext context, int index) {
              String heading = groupedPortfolioItems.keys.elementAt(index);
              List<PortfolioInfo> items = groupedPortfolioItems[heading]!;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section Header
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: Text(
                      heading,
                      style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w900,
                          color: Colors.red[800]),
                    ),
                  ),
                  // Portfolio Items
                  ...items.map((item) => Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 10.0),
                        child: PortfolioItem(portfolioitem: item),
                      )),
                  SizedBox(height: 20),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
