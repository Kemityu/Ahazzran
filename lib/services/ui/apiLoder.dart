import 'dart:math';

import '../../vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class ApiLoaderUI extends StatelessWidget {
  final String text;
  final List<Color> myColors = [
    UtilsColors.myBlue,
    UtilsColors.myOrange,
    UtilsColors.myPurple,
    UtilsColors.myYellow,
    UtilsColors.green
  ];

  final Random random = Random();
  final int index;

  ApiLoaderUI({super.key, required this.text}) : index = Random().nextInt(5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SpinKitPulsingGrid(color: myColors[index]),
          SizedBox(
            height: 15,
          ),
          Text(
            text,
            style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w500,
                color: UtilsColors.black,
                fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ],
      )),
    );
  }
}
