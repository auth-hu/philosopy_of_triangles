import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SelectSettings extends StatelessWidget {
  late Color fontGray;
  late double gameWidth;
  late IconData icons;
  late Color borderColer;
  SelectSettings({
    super.key,
    required this.fontGray,
    required this.gameWidth,
    required this.icons,
    required this.borderColer,
  });

  @override
  Widget build(BuildContext context) {
    return 
          Container(
            decoration: BoxDecoration(border: Border.all(color: borderColer)),
            child: IconButton(
              onPressed: () {},
              icon: Icon(icons, color: fontGray),
            ),
          );
  }
}
