// ignore_for_file: must_be_immutable

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:philosopy_of_triangles/ui/const/Colors.dart';

class MuneButtons extends StatelessWidget {
  late Color fontWhite;
  late double gameWidth;
  late String name;
  late VoidCallback? onPressed;
  MuneButtons({
    super.key,
    required this.fontWhite,
    required this.gameWidth,
    required this.name,
    required this.onPressed,
    });

  @override
  Widget build(BuildContext context) {
    return Center(
                            child: Container(
                              margin: EdgeInsets.only(bottom: 
                              Platform.isWindows ? 32 : 12
                              ),
                              width: gameWidth * 0.25,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: fontGray,
                                  width: Platform.isWindows ? 2 : 1.2
                                )
                              ),
                              child: MaterialButton(
                                onPressed: onPressed,
                                padding: EdgeInsets.symmetric(vertical: 
                                Platform.isWindows ? 16 : 0
                                ),
                                child: Text(
                                  name,
                                  style: GoogleFonts.rubik(
                                    fontWeight: FontWeight.bold,
                                    color: fontGray,
                                    fontSize: Platform.isWindows ? 
                                    gameWidth * 0.02 :
                                    gameWidth * 0.03
                                  ),
                                ),
                                ),
                            ),
                          );
  }
}