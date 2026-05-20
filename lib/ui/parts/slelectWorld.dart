// ignore: file_names
// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:philosopy_of_triangles/ui/const/Colors.dart';
import 'package:philosopy_of_triangles/ui/parts/selectGameWorld.dart';

class SelectWorld extends StatelessWidget {
  late bool isSelected;
  late double gameWidth;
  late String worldName;
  late String date;
  late VoidCallback onTap;
  SelectWorld(
    {
      super.key,
      required this.isSelected,
      required this.gameWidth,
      required this.worldName,
      required this.onTap,
      }
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: isSelected
            ? Border.all(color: fontWhite, width: 1.3)
            : Border.all(color: fontGray, width: 1.3),
      ),
      child: ListTile(
        title: Text(
          worldName,
          style: GoogleFonts.rubik(
            fontWeight: FontWeight.bold,
            fontSize: gameWidth * 0.015,
            color: fontWhite,
          ),
        ),
        subtitle: Text(
          "11:15 AM - 20 / 5 / 2022",
          style: GoogleFonts.rubik(
            fontWeight: FontWeight.bold,
            fontSize: gameWidth * 0.01,
            color: fontGray.withValues(alpha: 0.6),
            letterSpacing: 1.2,
          ),
        ),
        onTap: onTap,
        trailing: isSelected
            ? Container(
                margin: EdgeInsets.all(0),
                width: gameWidth * 0.15,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SelectSettings(
                      fontGray: fontGray,
                      gameWidth: gameWidth,
                      icons: Icons.play_arrow,
                      borderColer: fontGray,
                    ),
                    SelectSettings(
                      fontGray: fontGray,
                      gameWidth: gameWidth,
                      icons: Icons.settings,
                      borderColer: fontGray,
                    ),
                    SelectSettings(
                      fontGray: fontRed,
                      gameWidth: gameWidth,
                      icons: Icons.close,
                      borderColer: fontRed,
                    ),
                  ],
                ),
              )
            : null,
        // isSelected ?
      ),
    );
  }
}
