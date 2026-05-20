// ignore: file_names
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:philosopy_of_triangles/ui/PC_ui/SelectWorld.dart';
import 'package:philosopy_of_triangles/ui/const/Colors.dart';
import 'package:philosopy_of_triangles/ui/parts/buttons.dart';

class MuneStartPc extends StatefulWidget {
  const MuneStartPc({super.key});

  @override
  State<MuneStartPc> createState() => _MuneStartPcState();
}

class _MuneStartPcState extends State<MuneStartPc> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.png"),
                fit: BoxFit.cover
                )
            ),

            child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              double gameHight = constraints.maxHeight;
              double gameWidth = constraints.maxWidth;
              return Column(
                children: [
                  /* Title And Image Section Start */
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 16),
                      child: Text(
                        "Philosopy of Triangles",
                        style: GoogleFonts.rubik(
                          fontSize: gameWidth * 0.05,
                          color: fontGray,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),

                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: gameHight * 0.1),
                      child: Image.asset(
                        "assets/images/logo.png",
                        fit: BoxFit.cover,
                        ),
                    ),
                  ),
                  /* Title And Image Section End */

                  /* Mune Sction Start */
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: gameHight * 0.1),
                      height: gameHight * 0.47,
                      width: gameWidth * 0.5,
                      child: Column(
                        children: [
                          MuneButtons(
                            fontWhite: fontWhite,
                             gameWidth: gameWidth,
                              name: "START",
                              onPressed: (){
                                Navigator.push(context, MaterialPageRoute(
                                  builder: (context) => Selectworld(),
                                  )
                                  );
                              },
                              ),
                          MuneButtons(
                            fontWhite: fontWhite,
                             gameWidth: gameWidth,
                              name: "STTINGS",
                              onPressed: (){},
                              ),
                          MuneButtons(
                            fontWhite: fontWhite,
                             gameWidth: gameWidth,
                              name: "EXIT",
                              onPressed: (){},
                              ),
                        ],
                      ),
                    ),
                  ),
                  /* Mune Sction End */

                  /* Version And Copy Right Section Start */
                  Container(
                    margin: EdgeInsets.only(top: gameHight * 0.045, right: 8, left: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Text(
                            "V 1.0.0",
                            style: GoogleFonts.rubik(
                              fontWeight: FontWeight.bold,
                              color: fontWhite,
                            ),
                          ),
                        ),

                        Container(
                          child: Text(
                            "ALL COPYRIGHT TO AUTH",
                            style: GoogleFonts.rubik(
                              fontWeight: FontWeight.bold,
                              color: fontWhite,
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                  /* Version And Copy Right Section End */
                ],
              );
            },
          ),
          )
          ),
      ),
    );
  }
}