import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:philosopy_of_triangles/main.dart';
import 'package:philosopy_of_triangles/ui/MuneStart.dart';
import 'package:philosopy_of_triangles/ui/PC_ui/MuneStart.dart';
import 'package:philosopy_of_triangles/ui/const/Colors.dart';

class Selectworld extends StatefulWidget {
  const Selectworld({super.key});

  @override
  State<Selectworld> createState() => _SelectworldState();
}

class _SelectworldState extends State<Selectworld> {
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
                    fit: BoxFit.cover
                    ),
                ),
              ),

              BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 5,
                  sigmaY: 5
                ),
                child: Container(
                  color: Colors.black.withOpacity(0),
                ),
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
                          border: Border.all(
                            color: fontGray,
                            width: 1.4
                          )
                        ),
                        child: IconButton(
                          onPressed: (){
                            Navigator.pushReplacement(context, MaterialPageRoute(
                                  builder: (context) => Platform.isWindows ?
                                   MuneStartPc() :
                                   MuneStart(),
                                  )
                                  );
                          },
                           icon: Icon(
                            Icons.arrow_back,
                            color: fontGray,
                           )
                           ),
                      ),
                      /* Back Button Section End */

                      /* World Mune Section Start */
                      Center(
                        child: Container(
                          height: gameHight * 0.7,
                          width: gameWidth * 0.8,
                          margin: EdgeInsets.only(top: gameHight * 0.03),
                          decoration: BoxDecoration(
                            color: fontGray.withAlpha(48),
                            borderRadius: BorderRadius.circular(16)
                          ),
                          child: Column(
                            children: [
                              
                            ],
                          ),
                        ),
                      )
                      /* World Mune Section End */
                    ],
                  );
                },
              ),
            ],
          )
          ),
      ),
    );
  }
}