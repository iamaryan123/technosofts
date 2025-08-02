import 'package:flutter/material.dart';
import '../constants.dart';
import '../utils/statusbar_manager.dart';

class PrivacyPolicy extends StatelessWidget {
  PrivacyPolicy({Key? key}) : super(key: key);

  TextStyle normalStyle =
      TextStyle(fontSize: 14, color: Colors.black.withOpacity(0.5));
  TextStyle headingStyle =
      TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold);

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
          Text("Our",
              style: TextStyle(
                  color: Colors.black.withOpacity(0.5),
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          Text("Privacy Policy",
              style: TextStyle(
                  color: gradientStartColor,
                  fontSize: 30,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 50),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "TechnoSofts Software Development House operates the https://technosofts.net/ website. We are committed to protecting your privacy and act under applicable data and privacy protection laws. This Privacy Policy is designed to help you understand what kind of data we collect and how we process and use that information.",
                      style: normalStyle,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "What types of data are collected?",
                      style: headingStyle,
                    ),
                    Text(
                      "We may collect various types of information for various purposes to provide and improve our services to you.\n\nWhen we use our services, we may ask you to provide us with personally identifiable information that can be used to contact or identify you (“Personal Data”). Identifiable information may include, but is not limited to:\n\nEmail address\nName and surname\nPhone number\nCompany Name and Title\nCompany Address (including zip code)",
                      style: normalStyle,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Why are we processing your personal information?",
                      style: headingStyle,
                    ),
                    Text(
                      "We process information to provide you with services and information related to our business. This includes upgrading our services so they can meet your expectations. In addition, your information may be processed for marketing purposes for TechnoSofts products and services. TechnoSofts can also process your data for the following reasons:\n\nWe need to make a contract with you\nYou have permitted us to do so\nProcessing is in our legal interest and is not overridden by your rights\nCompliance with the law",
                      style: normalStyle,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Is it mandatory to provide us with your personal data?",
                      style: headingStyle,
                    ),
                    Text(
                      "No. Your personal information is freely provided. However, failure to provide us with the information marked as necessary to enable the operation of the service will prevent us from providing the services to you.",
                      style: normalStyle,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "How long will your personal data be processed?",
                      style: headingStyle,
                    ),
                    Text(
                      "Your information will be processed until you withdraw your permission to operate. About our website and services, your information will be processed during the provision of services and, in some cases, thereafter; however, only when this is permitted or required by applicable law, e.g. for statistical, social, or claim-related purposes.",
                      style: normalStyle,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Cookies and Usage Data",
                      style: headingStyle,
                    ),
                    Text(
                      "We may use your information to contact you through newsletters, blog digests, marketing or promotional materials, and other information you may be interested in. You may opt-out of receiving any, or all, of these communications from us by following the ‘unsubscribe’ link or instructions provided in any email we send at the bottom of the page.",
                      style: normalStyle,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Your Transactions/Payment Method Information",
                      style: headingStyle,
                    ),
                    Text(
                      "We collect or request information relating to your purchase or use of our products or services and other communications with us. Such information may include, for example, details of inquiries or requests made, products and services provided (including delivery details), purchase details (including payments made, credit card details, payment address, credit check, and other such financial information), contract details between you and us, and other transaction information.",
                      style: normalStyle,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Credentials",
                      style: headingStyle,
                    ),
                    Text(
                      "Depending on the Services you use, you can provide us with your own website credentials (such as SSH, FTP, and SFTP username and password). Jetpack and Vault-Press users can provide us with these credentials to use our one-click recovery feature if there is a problem with their site.",
                      style: normalStyle,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Job Applicants Information",
                      style: headingStyle,
                    ),
                    Text(
                      "If you are applying for a job with us – fine! You can provide us with details such as your name, contact details, resume or CV, educational details, and verification of work authorization as part of the application process.",
                      style: normalStyle,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Your Privacy Rights",
                      style: headingStyle,
                    ),
                    Text(
                      "Your data protection rights include the right to access, modify, update or request the deletion of your personal information. You also have the right to withdraw the permission you gave us.",
                      style: normalStyle,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
