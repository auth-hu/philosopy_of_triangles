import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:philosopy_of_triangles/ui/MuneStart.dart';
import 'package:philosopy_of_triangles/ui/PC_ui/MuneStart.dart';
import 'package:philosopy_of_triangles/ui/const/Colors.dart';
import 'package:philosopy_of_triangles/ui/parts/slelectWorld.dart';

class Selectworld extends StatefulWidget {
  Selectworld({super.key});

  @override
  State<Selectworld> createState() => _SelectworldState();
}

class _SelectworldState extends State<Selectworld> {
  int selectedIndex = -1;
  List worldList = ['world1', 'world2', 'world3', 'world4', 'world5', 'world6'];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/background.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(color: Colors.black.withOpacity(0)),
              ),

              LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  double gameHight = constraints.maxHeight;
                  double gameWidth = constraints.maxWidth;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /* Back Button Section Start */
                      Container(
                        margin: EdgeInsets.only(top: 16, left: 16),
                        decoration: BoxDecoration(
                          border: Border.all(color: fontGray, width: 1.4),
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Platform.isWindows
                                    ? MuneStartPc()
                                    : MuneStart(),
                              ),
                            );
                          },
                          icon: Icon(Icons.arrow_back, color: fontGray),
                        ),
                      ),
                      /* Back Button Section End */

                      /* World Mune Section Start */
                      Center(
                        child: Container(
                          height: gameHight * 0.75,
                          width: gameWidth * 0.8,
                          margin: EdgeInsets.only(top: gameHight * 0.03),
                          decoration: BoxDecoration(
                            color: fontGray.withAlpha(48),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /* Title Section Start */
                              Container(
                                margin: EdgeInsets.only(top: 16, left: 16),
                                child: Text(
                                  "WORLDS :",
                                  style: GoogleFonts.rubik(
                                    fontWeight: FontWeight.bold,
                                    fontSize: gameWidth * 0.02,
                                    color: fontWhite,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 16),
                                child: Divider(color: fontGray, thickness: 1.2),
                              ),
                              /* Title Section End */

                              /* list Of World Games Section Start */
                              Container(
                                height: gameHight * 0.6,
                                child: ListView.builder(
                                  itemCount: worldList.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                        return SelectWorld(
                                          isSelected: selectedIndex == index,
                                          gameWidth: gameWidth,
                                          worldName: worldList[index]
                                              .toString(),
                                          onTap: () {
                                            setState(() {
                                              selectedIndex = index;
                                            });
                                          },
                                        );
                                      },
                                ),
                              ),
                              /* list Of World Games Section End */
                            ],
                          ),
                        ),
                      ),
                      /* World Mune Section End */
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
