// ignore_for_file: camel_case_types, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/snakbar.dart';
import 'package:technosofts/utils/statusbar_manager.dart';

class Payment_details extends StatefulWidget {
  const Payment_details({Key? key}) : super(key: key);

  @override
  State<Payment_details> createState() => _Payment_detailsState();
}

class _Payment_detailsState extends State<Payment_details> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
            Text("Payment", style: TextStyle(color: Colors.black.withOpacity(0.5), fontSize: 20, fontWeight: FontWeight.bold)),
            Text("Methods", style: TextStyle(color: gradientStartColor, fontSize: 30, fontWeight: FontWeight.bold)),
            SizedBox(height: 50),
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Container(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          BankDetails(
                            name: "Habib Bank Limited",
                            accTitle: 'TechnoSofts',
                            accNo: '05197901522403',
                            branchCode: '0519',
                            ibanNo: 'PK66 HABB 0005197901522403',
                            mobileNo: '0303-8466791',
                            swiftCode: 'HABBPKKAXXX ',
                            imgUrl: 'assets/Bank/hbl.jpg',
                          ),
                          
                          SizedBox(
                            height: 30,
                          ),
                          BankDetails(
                            name: "United Bank Limited",
                            accTitle: 'Muhammad Umar Javid',
                            accNo: '0109 0002 5731 1438',
                            branchCode: '127',
                            ibanNo: 'PK21 UNIL 0109 0002 5731 1438',
                            mobileNo: '0303-8466791',
                            swiftCode: 'UNILPKKAXXX',
                            imgUrl: 'assets/Bank/ubl.jpg',
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          MobileWallets(
                            name: "JazzCash",
                            accNo: '0303-8466791',
                            accTitle: 'Muhammad Umar Javid',
                            imgURL: 'assets/Bank/jazzcash.jpg',
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          MobileWallets(
                            name: "Easypaisa",
                            accNo: '0331-6166114',
                            accTitle: 'Muhammad Umar Javid',
                            imgURL: 'assets/Bank/easypaise.jpg',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MobileWallets extends StatelessWidget {
  final String? name;
  final String? imgURL;
  final String? accTitle;
  final String? accNo;
  const MobileWallets({
    Key? key,
    required this.name,
    required this.imgURL,
    required this.accNo,
    required this.accTitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(height: 100, child: Image.asset(imgURL.toString())),
          Text(
            name!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                  onLongPress: () {
                    Clipboard.setData(new ClipboardData(text: accTitle.toString())).then((_) {
                      CustomWidgets.buildsimpleSnackbar(context, 'Text Copied ' + accTitle.toString());
                    });
                  },
                  child: Wrap(
                    children: [
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'Account Title: ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          accTitle.toString(),
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    ],
                  )),
              SizedBox(
                height: 10,
              ),
              GestureDetector(
                  onLongPress: () {
                    Clipboard.setData(new ClipboardData(text: accNo.toString())).then((_) {
                      CustomWidgets.buildsimpleSnackbar(context, 'Text Copied ' + accNo.toString());
                    });
                  },
                  child: Wrap(
                    children: [
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'Account No# ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      FittedBox(
                        child: Text(
                          accNo.toString(),
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    ],
                  )),
            ],
          ),
        ],
      ),
    );
  }
}

class BankDetails extends StatelessWidget {
  final String? name;
  final String? imgUrl;
  final String? accTitle;
  final String? accNo;
  final String? branchCode;
  final String? ibanNo;
  final String? mobileNo;
  final String? swiftCode;
  const BankDetails(
      {Key? key,
      required this.imgUrl,
      required this.accTitle,
      required this.accNo,
      required this.branchCode,
      required this.ibanNo,
      required this.mobileNo,
      required this.swiftCode,
      required this.name})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(height: 100, child: Image.asset(imgUrl.toString())),
          ),
          Text(
            name!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                  onLongPress: () {
                    Clipboard.setData(new ClipboardData(text: accTitle.toString())).then((_) {
                      CustomWidgets.buildsimpleSnackbar(context, 'Text Copied ' + accTitle.toString());
                    });
                  },
                  child: Wrap(
                    children: [
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'Account Title: ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        accTitle.toString(),
                        style: TextStyle(fontSize: 16),
                      )
                    ],
                  )),
              SizedBox(
                height: 10,
              ),
              GestureDetector(
                  onLongPress: () {
                    Clipboard.setData(new ClipboardData(text: accNo.toString())).then((_) {
                      CustomWidgets.buildsimpleSnackbar(context, 'Text Copied ' + accNo.toString());
                    });
                  },
                  child: Wrap(
                    children: [
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'Account No# ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        accNo.toString(),
                        style: TextStyle(fontSize: 16),
                      )
                    ],
                  )),
              SizedBox(
                height: 10,
              ),
              GestureDetector(
                  onLongPress: () {
                    Clipboard.setData(new ClipboardData(text: branchCode.toString())).then((_) {
                      CustomWidgets.buildsimpleSnackbar(context, 'Text Copied ' + branchCode.toString());
                    });
                  },
                  child: Wrap(
                    children: [
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'Branch code: ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          branchCode.toString(),
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    ],
                  )),
              SizedBox(
                height: 10,
              ),
              GestureDetector(
                  onLongPress: () {
                    Clipboard.setData(new ClipboardData(text: ibanNo.toString())).then((_) {
                      CustomWidgets.buildsimpleSnackbar(context, 'Text Copied ' + ibanNo.toString());
                    });
                  },
                  child: Wrap(
                    children: [
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'IBAN: ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          ibanNo.toString(),
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    ],
                  )),
              SizedBox(
                height: 10,
              ),
              GestureDetector(
                  onLongPress: () {
                    Clipboard.setData(new ClipboardData(text: mobileNo.toString())).then((_) {
                      CustomWidgets.buildsimpleSnackbar(context, 'Text Copied ' + mobileNo.toString());
                    });
                  },
                  child: Wrap(
                    children: [
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'Mobile# ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          mobileNo.toString(),
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    ],
                  )),
              SizedBox(
                height: 10,
              ),
              GestureDetector(
                  onLongPress: () {
                    Clipboard.setData(new ClipboardData(text: swiftCode.toString())).then((_) {
                      CustomWidgets.buildsimpleSnackbar(context, 'Text Copied ' + swiftCode.toString());
                    });
                  },
                  child: Wrap(
                    children: [
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'Swift Code: ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          swiftCode.toString(),
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    ],
                  )),
            ],
          )
        ],
      ),
    );
  }
}
