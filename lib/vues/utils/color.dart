import 'package:flutter/material.dart';

class UtilsColors {
  //static Color backgroundColor = Color(0xFFE0E0E0); //Color.fromARGB(255, 243, 238, 233)
  static Color backgroundColor = Color(0xFFF7FAFC); //Color.fromARGB(255, 243, 238, 233)
  static Color backgroundColor1 = Color.fromARGB(255, 222, 222, 222);


  // Universal Colors
  static Color white = Color.fromARGB(255, 255, 255, 255);
  static Color black = Color.fromARGB(255, 0, 0, 0);
  static Color red = Color.fromRGBO(146, 7, 7, 1);
  static Color whiteProfile = Color.fromRGBO(247, 250, 252, 1);

  // Arc Colors
  static Color green = Color.fromARGB(255, 15, 121, 37);

  // Universal Colors (Opaity--)
  static Color white40 = Color.fromRGBO(255, 255, 255, 0.4);
  static Color black40 = Color.fromRGBO(0, 0, 0, 0.4);

  // My Gradients Colors

  // My Colors
  static Color myBlue = Color(0xFF099ECD);
  static Color myBlueS1 = Color.fromARGB(255, 0, 0, 40);
  static Color myBlueS = Color(0XFF054F67);
  static Color myYellow = Color(0xFFFAFF00);
  static Color myPurple = Color(0xFFBF00EF);
  static Color myOrange = Color(0xFFEE7D31);

  static Color fondCardTempColor = Color.fromARGB(255, 227, 227, 227);

  static LinearGradient myBlueGradient= LinearGradient( colors: [ UtilsColors.myBlueS  ,UtilsColors.myBlue ]);
}
