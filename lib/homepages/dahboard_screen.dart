// // ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors, unused_field, unnecessary_new
// import 'package:flutter/material.dart';
// import 'package:technosofts/constants.dart';
// import 'package:technosofts/homepages/home_page.dart';
// import 'package:technosofts/otherscreens/profile.dart';
// import 'package:technosofts/portfolio/portfoliopage.dart';
// import 'package:google_nav_bar/google_nav_bar.dart';
// import 'package:line_icons/line_icons.dart';

// class DashboardPage extends StatefulWidget {
//   @override
//   _DashboardPageState createState() => _DashboardPageState();
// }

// class _DashboardPageState extends State<DashboardPage> {
//   Future<bool> _onWillPop() async {
//     return (await showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             title: Text('Are you sure?'),
//             content: Text('Do you want to exit the App'),
//             actions: <Widget>[
//               TextButton(
//                 onPressed: () => Navigator.of(context).pop(false),
//                 child: Text('No'),
//               ),
//               TextButton(
//                 onPressed: () => Navigator.of(context).pop(true),
//                 child: Text('Yes'),
//               ),
//             ],
//           ),
//         )) ??
//         false;
//   }

//   int _selectedIndex = 0;
//   static final List<Widget> _bottomNavView = [HomePage(), Portfolio_Page(), Profile_page()];

//   @override
//   Widget build(BuildContext context) {
//     return new WillPopScope(
//       onWillPop: _onWillPop,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: Center(
//           child: _bottomNavView.elementAt(_selectedIndex),
//         ),
//         bottomNavigationBar: Container(
//           margin: EdgeInsets.all(20),
//           height: MediaQuery.of(context).size.height / 12,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(100),
//             boxShadow: [
//               BoxShadow(
//                 blurRadius: 30,
//                 color: Colors.black.withOpacity(0.1),
//               )
//             ],
//           ),
//           child: SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
//               child: GNav(
//                 rippleColor: gradientStartColor.withOpacity(0.3),
//                 backgroundColor: Colors.transparent,
//                 gap: 8,
//                 activeColor: gradientStartColor,
//                 iconSize: 24,
//                 padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                 duration: Duration(milliseconds: 400),
//                 tabBackgroundColor: gradientStartColor.withOpacity(0.15),
//                 // ignore: prefer_const_literals_to_create_immutables
//                 tabs: [
//                   GButton(
//                     iconSize: 30,
//                     text: 'Home',
//                     iconColor: gradientStartColor,
//                     icon: Icons.home_max_rounded,
//                   ),
//                   GButton(
//                     iconSize: 30,
//                     text: 'Portfolio',
//                     iconColor: gradientStartColor,
//                     icon: LineIcons.productHunt,
//                   ),
//                   GButton(
//                     iconSize: 30,
//                     text: 'About',
//                     iconColor: gradientStartColor,
//                     icon: Icons.account_balance_outlined,
//                   ),
//                 ],
//                 selectedIndex: _selectedIndex,
//                 onTabChange: (index) {
//                   setState(() {
//                     _selectedIndex = index;
//                   });
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
