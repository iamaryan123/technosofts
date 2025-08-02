// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:technosofts/widgets/process_item.dart';

import '../constants.dart';
import '../utils/statusbar_manager.dart';

class Process extends StatelessWidget {
  Process({Key? key}) : super(key: key);

  List _items = [
    {
      "icon": Icons.calculate,
      "title": "Requirement Analysis",
      "description": "First of all we accept the business challenge from our Loving Client and save it in the brightly defined needs and wishes of our Client in documentary form."
    },
    {"icon": Icons.money_off, "title": "SWOT or PEST Analysis", "description": "Podcasting operational change management inside of workflows to establish a framework technology."},
    {"icon": Icons.design_services, "title": "Software Design", "description": "We create design using agile methodology from problem domain to solution domain."},
    {"icon": Icons.umbrella, "title": "Planinng the executions", "description": "Seamlessly visualize quality intellectual capital without superior collaboration and idea-sharing."},
    {"icon": Icons.taxi_alert, "title": "Execute Process", "description": "Quickly cultivate optimal processes and tactical architectures. Iterate covalent strategic theme."},
    {"icon": Icons.attach_money, "title": "Measure Results", "description": "Continually reintermediate integrated processes through technically sound intellectual capital."},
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
          Text("Our", style: TextStyle(color: Colors.black.withOpacity(0.5), fontSize: 20, fontWeight: FontWeight.bold)),
          Text("Process", style: TextStyle(color: gradientStartColor, fontSize: 30, fontWeight: FontWeight.bold)),
          SizedBox(height: 50),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              itemBuilder: (context, index) {
                final item = _items[index];

                return ProcessItem(
                  icon: item["icon"],
                  description: item["description"],
                  title: item["title"],
                  index: index + 1,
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
