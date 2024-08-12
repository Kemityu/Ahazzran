import 'package:shared_preferences/shared_preferences.dart';

import '../../../components/screens/resultGame.dart';
import 'step4_email.dart';
import 'package:flutter/material.dart';

class Step3_Niveau extends StatefulWidget {
  final String niveau;
  final int temps;
  Step3_Niveau({super.key, this.niveau = "null", required this.temps});

  _Step3_Niveau createState() => _Step3_Niveau();
}

class _Step3_Niveau extends State<Step3_Niveau> {
  goToStep4() async {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => Step4_Email()));
  }

  @override
  Widget build(BuildContext context) {
    return ResultGame(
      niveau: widget.niveau,
      onPressed: goToStep4,
      temps: widget.temps
    );
  }
}
