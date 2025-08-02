// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:technosofts/TeamMembers/model/team.dart';
import 'package:technosofts/constants.dart';
import 'package:technosofts/widgets/team_item.dart';

import '../utils/statusbar_manager.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TeamMembers extends StatefulWidget {
  final managementTeam? managementItem;
  final webTeam? webteamItem;
  final mobileTeam? mobileteamItem;
  final graphicTeam? graphicteamItem;
  final marketingTeam? marketeamItem;
  final sawTeam? saqteamItem;
  final contentTeam? contentteamItem;

  const TeamMembers(
      {Key? key,
      this.managementItem,
      this.contentteamItem,
      this.marketeamItem,
      this.graphicteamItem,
      this.mobileteamItem,
      this.saqteamItem,
      this.webteamItem})
      : super(key: key);

  @override
  State<TeamMembers> createState() => _TeamMembersState();
}

class _TeamMembersState extends State<TeamMembers> {
  late TextEditingController _idController;
  late TextEditingController _seekToController;

  double _volume = 100;
  bool _muted = false;
  bool _isPlayerReady = false;
  @override
  void initState() {
    super.initState();
    // _controller = YoutubePlayerController(
    //   initialVideoId: 'FPalM1p5MLQ',
    //   flags: const YoutubePlayerFlags(
    //     mute: false,
    //     autoPlay: false,
    //     disableDragSeek: false,
    //     loop: false,
    //     isLive: false,
    //     forceHD: false,
    //     enableCaption: false,
    //   ),
    // )..addListener(listener);
    _idController = TextEditingController();
    _seekToController = TextEditingController();
    // _videoMetaData = const YoutubeMetaData();
    // _playerState = PlayerState.unknown;
  }

  // void listener() {
  //   if (_isPlayerReady && mounted && !_controller.value.isFullScreen) {
  //     setState(() {
  //       _playerState = _controller.value.playerState;
  //       _videoMetaData = _controller.metadata;
  //     });
  //   }
  // }

  @override
  void deactivate() {
    // Pauses video while navigating to next page.
    // _controller.pause();
    super.deactivate();
  }

  @override
  void dispose() {
    // _controller.dispose();
    _idController.dispose();
    _seekToController.dispose();
    super.dispose();
  }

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
          Text("TechnoSofts",
              style: TextStyle(
                  color: Colors.black.withOpacity(0.5),
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          Text("Team",
              style: TextStyle(
                  color: gradientStartColor,
                  fontSize: 30,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 50),
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                          child: Container(
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100)),
                              height: 200,
                              child: Image.asset('assets/AllTeam/2.jpg')),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          'Founder & CEO',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          'Muhammad Umar',
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    AnimationLimiter(
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: ScrollPhysics(),
                        padding: EdgeInsets.symmetric(vertical: 15),
                        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 150,
                            childAspectRatio: 1.4 / 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            mainAxisExtent: 200),
                        itemCount: managementTeamItem.length,
                        itemBuilder: (BuildContext ctx, index) {
                          final item = managementTeamItem[index];

                          return AnimationConfiguration.staggeredList(
                            position: index,
                            duration: const Duration(milliseconds: 800),
                            child: SlideAnimation(
                              verticalOffset: 50.0,
                              child: FadeInAnimation(
                                child: TeamItem(
                                    image: item.iconImage,
                                    name: item.name,
                                    post: item.description),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    FittedBox(
                      child: Text(
                        'Web Development Department',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    AnimationLimiter(
                      child: GridView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(vertical: 15),
                          physics: ScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 150,
                                  childAspectRatio: 1.4 / 2,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  mainAxisExtent: 200),
                          itemCount: webTeamItem.length,
                          itemBuilder: (BuildContext ctx, index) {
                            final item = webTeamItem[index];

                            return AnimationConfiguration.staggeredList(
                              position: index,
                              duration: const Duration(milliseconds: 800),
                              child: SlideAnimation(
                                verticalOffset: 50.0,
                                child: FadeInAnimation(
                                    child: TeamItem(
                                        image: item.iconImage,
                                        name: item.name,
                                        post: item.description)),
                              ),
                            );
                          }),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    FittedBox(
                      child: Text(
                        'Mobile & Desktop App Department',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      physics: ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 150,
                          childAspectRatio: 1.4 / 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 200),
                      itemCount: mobileTeamItem.length,
                      itemBuilder: (BuildContext ctx, index) {
                        final item = mobileTeamItem[index];
                        return TeamItem(
                            image: item.iconImage,
                            name: item.name,
                            post: item.description);
                      },
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    FittedBox(
                      child: Text(
                        'Graphic Designing Department',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      physics: ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 150,
                          childAspectRatio: 1.4 / 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 200),
                      itemCount: graphicTeamItem.length,
                      itemBuilder: (BuildContext ctx, index) {
                        final item = graphicTeamItem[index];

                        return TeamItem(
                            image: item.iconImage,
                            name: item.name,
                            post: item.description);
                      },
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    FittedBox(
                      child: Text(
                        'Digital Marketing Department',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      physics: ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 150,
                          childAspectRatio: 1.4 / 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 200),
                      itemCount: contentTeamItem.length,
                      itemBuilder: (BuildContext ctx, index) {
                        final item = contentTeamItem[index];

                        return TeamItem(
                            image: item.iconImage,
                            name: item.name,
                            post: item.description);
                      },
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    FittedBox(
                      child: Text(
                        'Marketing Department',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      physics: ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 150,
                          childAspectRatio: 1.4 / 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 200),
                      itemCount: marketingTeamItem.length,
                      itemBuilder: (BuildContext ctx, index) {
                        final item = marketingTeamItem[index];

                        return TeamItem(
                            image: item.iconImage,
                            name: item.name,
                            post: item.description);
                      },
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    FittedBox(
                      child: Text(
                        'Accountant Department',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      physics: ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 150,
                          childAspectRatio: 1.4 / 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 200),
                      itemCount: accountantDepartment.length,
                      itemBuilder: (BuildContext ctx, index) {
                        final item = accountantDepartment[index];

                        return TeamItem(
                            image: item.iconImage,
                            name: item.name,
                            post: item.description);
                      },
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    FittedBox(
                      child: Text(
                        'Management Department',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      physics: ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 150,
                          childAspectRatio: 1.4 / 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 200),
                      itemCount: managementDepartment.length,
                      itemBuilder: (BuildContext ctx, index) {
                        final item = managementDepartment[index];

                        return TeamItem(
                            image: item.iconImage,
                            name: item.name,
                            post: item.description);
                      },
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    FittedBox(
                      child: Text(
                        'Other Staff',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      physics: ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 150,
                          childAspectRatio: 1.4 / 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 200),
                      itemCount: officeBoy.length,
                      itemBuilder: (BuildContext ctx, index) {
                        final item = officeBoy[index];

                        return TeamItem(
                            image: item.iconImage,
                            name: item.name,
                            post: item.description);
                      },
                    ),
                    // FittedBox(
                    //   child: Text(
                    //     'SQA Department',
                    //     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    //   ),
                    // ),
                    // GridView.builder(
                    //     shrinkWrap: true,
                    //     physics: ScrollPhysics(),
                    //     gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 150, childAspectRatio: 1.1 / 2.2, crossAxisSpacing: 5, mainAxisSpacing: 5),
                    //     itemCount: saqTeamItem.length,
                    //     itemBuilder: (BuildContext ctx, index) {
                    //       return Card(
                    //         child: Container(
                    //           child: Padding(
                    //             padding: const EdgeInsets.all(8.0),
                    //             child: Column(
                    //               crossAxisAlignment: CrossAxisAlignment.start,
                    //               children: [
                    //                 SizedBox(
                    //                   height: 100,
                    //                   child: Center(
                    //                     child: Image(image: AssetImage(saqTeamItem[index].iconImage), fit: BoxFit.cover),
                    //                   ),
                    //                 ),
                    //                 SizedBox(
                    //                   height: 10,
                    //                 ),
                    //                 Center(
                    //                   child: Text(
                    //                     saqTeamItem[index].description,
                    //                     textAlign: TextAlign.center,
                    //                     style: TextStyle(fontSize: 12),
                    //                   ),
                    //                 ),
                    //                 SizedBox(
                    //                   height: 5,
                    //                 ),
                    //                 Center(
                    //                   child: Text(saqTeamItem[index].name, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    //                 ),
                    //               ],
                    //             ),
                    //           ),
                    //           decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.all(Radius.circular(10))),
                    //         ),
                    //       );
                    //     }),
                    // SizedBox(
                    //   height: 30,
                    // ),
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
