import 'dart:math';

import '../../vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class ApiLoaderUI extends StatelessWidget {
  final List<Color> myColors = [
    UtilsColors.myBlue,
    UtilsColors.myOrange,
    UtilsColors.myPurple,
    UtilsColors.myYellow,
    UtilsColors.green
  ];

  final Random random = Random();
  final int index; 

  ApiLoaderUI({super.key}) : index = Random().nextInt(5);

  @override
  Widget build(BuildContext context) {
    return Center(child: SpinKitPulsingGrid(color: myColors[index]));
  }
}
