// ignore_for_file: unused_import

import 'dart:io';

import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:philosopy_of_triangles/ui/MuneStart.dart';
import 'package:philosopy_of_triangles/ui/PC_ui/MuneStart.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Flame.device.fullScreen();
  await Flame.device.setLandscape();
  runApp(
    Platform.isWindows ? MuneStartPc() :
     MuneStart()
  );
}