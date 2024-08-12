import 'package:app/vues/utils/color.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../components/screens/resultGame.dart';
import 'step5_email.dart';
import 'package:flutter/material.dart';

class Step4_Niveau extends StatefulWidget {
  final String niveau;
  final int temps;
  Step4_Niveau({super.key, this.niveau = "null", required this.temps});

  _Step4_Niveau createState() => _Step4_Niveau();
}

class _Step4_Niveau extends State<Step4_Niveau> {
  goToStep4() async {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => Step5_Email()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
                backgroundColor: UtilsColors.backgroundColor,

      body:  ResultGame(
      niveau: widget.niveau,
      onPressed: goToStep4,
      temps: widget.temps, cauris: '150',
    ));
  }
}
