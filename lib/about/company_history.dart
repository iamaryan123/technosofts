// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:technosofts/about/company_history_item.dart';

import '../constants.dart';
import '../utils/statusbar_manager.dart';

class CompanyHistory extends StatelessWidget {
  CompanyHistory({Key? key}) : super(key: key);

  List _items = [
    {
      "date": "Oct, 2018",
      "title": "TechnoSofts Founded",
      "description":
          "TechnoSofts, a pioneering software company, was founded in October 2018 by the visionary entrepreneur Muhammad Umar Javid. With relentless determination and strategic foresight, he navigated the intricate landscapes of the business world during the company’s nascent years, transforming his vision into a thriving reality. As the current President and CEO of TechnoSofts, he continues to steer the company toward innovative horizons, blending cutting-edge technology with a passion for excellence to redefine the boundaries of software solutions.",
      "icon": Icons.light,
    },
    {
      "date": "Oct, 2018",
      "title": "Sialkot Cant Office Opened",
      "description":
          "Amidst tireless days and sleepless nights, the grand inauguration of TechnoSofts’ Sialkot Cantt office marked a monumental achievement. Spearheaded by the indefatigable efforts of Muhammad Umar Javid, this milestone moment was nothing short of a dream realized. Witnessing the fruition of his labor was undoubtedly the pinnacle of his journey, yet it served as a mere prelude to the boundless possibilities awaiting on the horizon.",
      "icon": Icons.business_outlined,
    },
    {
      "date": "Oct, 2018",
      "title": "Company Registered",
      "description":
          "Muhammad Umar Javid’s strategic leadership is evident as TechnoSofts expands its team. Through rigorous recruitment efforts, the company has attracted a diverse group of talented professionals, both male and female, dedicated to driving success, fostering team cohesion, and delivering exceptional service to customers.",
      "icon": Icons.app_registration_outlined,
    },
    {
      "date": "Dec, 2018",
      "title": "Team Starts Growing",
      "description":
          "Of course, no company can grow without strong leadership. Muhammad Umar believes that recruiting and retaining outstanding individuals at every level is the key to success and longevity. So, TechnoSofts started recruitment and now TechnoSofts have professional male and female staff who possess unique skills and abilities, each dedicated to building a successful company, dedicated to developing an energetic team and dedicated to serving our customers.",
      "icon": Icons.person_add,
    },
    {
      "date": "Jan, 2018",
      "title": "First Large Client",
      "description":
          "In Jan 2018, TechnoSofts achieved a pivotal milestone by securing its first major client. We developed a sophisticated e-commerce platform and accompanying Android and iOS applications tailored to the client’s needs. This successful project marked the beginning of our journey towards delivering innovative solutions that surpass client expectations.",
      "icon": Icons.people_alt_sharp
    },
    {
      "date": "Feb, 2019",
      "title": "Expanding to International Market",
      "description":
          "TechnoSofts initially focused on delivering exceptional IT services to clients within Pakistan until February 2019. Since then, our global footprint has expanded significantly. Today, we serve a diverse clientele, offering a comprehensive suite of IT solutions to businesses worldwide. With dedicated representatives strategically positioned in various countries, we provide personalized and localized support, ensuring seamless collaboration and unparalleled service quality. This international expansion has not only widened our reach but also enriched our expertise, empowering us to deliver innovative solutions that transcend geographical boundaries and meet the evolving needs of our global clients.",
      "icon": Icons.bar_chart_rounded,
    },
    {
      "date": "Sep, 2020",
      "title": "Office Shifted",
      "description":
          "Muhammad Umar Javid expanded TechnoSofts after 2 years with a new branch at Tanveer Tower, Gohad Pur Road, Sialkot. Conveniently near the Daraz Office, this strategic location signifies growth and commitment to clients. The relocation was prompted by the increase in the number of employees, reflecting the company’s dedication to accommodating its growing team. The office houses 30+ experts, fostering a diverse and dynamic workplace with male and female professionals. This expansion enhances TechnoSofts’ ability to deliver top-notch services and solutions across industries, solidifying its position as a leader in the software industry.",
      "icon": Icons.business_outlined,
    },
    {
      "date": "Aug, 2021",
      "title": "Pioneering Success through Clients Growing",
      "description":
          """important achievement that we are proud of is the fact that we completed more than 300 website projects. Each project seen from a technical standpoint is much more than a story of accomplishment – it’s a story of a community, invention and professionalism. It has been our opportunity to work with great clients in different industries, ranging from young businesses, established as startups and large companies with the corporate base of at least the 50th place and beyond, and different fields of specialization in fields that are e-commerce, healthcare, education and others.
Tomorrow, like today and every before today we will never leave the process of boundary shifting, best results and molding the future of software solutions. Our list of more than 300 websites that we have designed prior to this also speaks volume about our past achievements and our capability to achieve more in future.
""",
      "icon": Icons.people_outlined,
    },
    {
      "date": "May, 2022",
      "title":
          "Voted as one of the most successful Software developing Companies in 2021",
      "description":
          "Optimize choices to increase the chances for the implementation of high impact pilot testable value added activities. This is aimed at bridging the digital divide through improved Click Through Rates using the successes got from DevOps. But to incorporate a strong focus on innovation, whilst maintaining practical and measurable economic returns, employ nanotechnology across the digital space. Being selective, it is possible to direct efforts to the generation of high yield intellectual capital and then create customized technologies. Blending of new competencies as the core competencies emerges mainly aligned with the process driven communities that could sustain efficiency and innovation.",
      "icon": Icons.business_outlined,
    },
    {
      "date": "Jan, 2024",
      "title":
          "Our journey towards a new office and expanding horizons with an expanded Team",
      "description":
          "Our company moved to a new office in january 2024 in City Square, R-7, Khadim Ali Road near Model Town. This particular strategy is feedback of our desire to ensure we deliver quality work to the clients while catering for the growing workforce. With this kind of change as we progress, this relocation molds into a culture of innovation, cooperation and invention. As a result, TechnoSofts has now a stronger and more dynamic team intact to embrace further the technological advancement to be abreast of providing our clients and stakeholders the most excellent solutions.",
      "icon": Icons.people_alt
    },
    {
      "date": "Jan, 2024",
      "title": "1st Largest Software & Web Development Company in Sialkot",
      "description":
          """TechnoSofts has grown and developed as the pioneer software company in Sialkot with the vision to change the way that business firms work through the incorporation of the advanced technology. Our mission right from our start has been to offer quality and efficient and integrated business solution services to solve all operations processes.
Services that we provide include Web designing and development, Company portfolio sets, Graphics designing, Software and Mobile application development, Social Media Marketing, Online/Internet Marketing, and Search Engine Optimization. All the services are planned to reflect the new requirements of contemporary companies, increase the effectiveness, adaptability, and competitiveness of the company.
By having competent personnel in the organization and the firm’s commitment to embracing technology, we have positioned ourselves as the business solution providers to organizations that seek and value technological advancement and innovation. We have a long way to go to become known as the premier software company in Sialkot and our path to this achievement is to learn, adapt and ensure that the client is always satisfied.
""",
      "icon": Icons.donut_large_rounded
    },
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
          SizedBox(height: 20),
          Text("Technosofts",
              style: TextStyle(
                  color: Colors.black.withOpacity(0.5),
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          Text("History",
              style: TextStyle(
                  color: gradientStartColor,
                  fontSize: 30,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 50),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemBuilder: (context, index) {
                final item = _items[index];
                return CompanyHistoryItem(
                  title: item["title"],
                  date: item["date"],
                  description: item["description"],
                  icon: item["icon"],
                );
              },
              separatorBuilder: (con, index) => Divider(height: 40),
              itemCount: _items.length,
            ),
          ),
        ],
      ),
    );
  }
}
