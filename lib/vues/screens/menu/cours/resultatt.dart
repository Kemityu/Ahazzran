// import 'package:app/vues/screens/home.dart';
// import 'package:app/vues/screens/menu/MenuView.dart';
// import 'package:app/vues/utils/color.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../../components/screens/resultGame.dart';
// import 'step5_email.dart';
// import 'package:flutter/material.dart';

// class Step4_Niveau extends StatefulWidget {
//   final String niveau;
//   final int temps;
//   final int points;
//   final int correctAnswers;
//   final int incorrectAnswers;
//   final String type;
//   const Step4_Niveau(
//       {super.key,
//       required this.niveau,
//       required this.temps,
//       required this.points,
//       required this.correctAnswers,
//       required this.incorrectAnswers,
//       required this.type});

//   _Step4_Niveau createState() => _Step4_Niveau();
// }

// class _Step4_Niveau extends State<Step4_Niveau> {
//   goToStep4() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('points', widget.points.toString() ?? '');
//     Navigator.push(
//         context, MaterialPageRoute(builder: (context) => Step5_Email()));
//   }

//   goToMenu() async {
//     Navigator.push(
//         context, MaterialPageRoute(builder: (context) => Homeview()));
//   }

//   @override
//   Widget build(BuildContext context) {
//     print("Niveau: ${widget.niveau}");
//     print("Temps: ${widget.temps}");
//     print("Points: ${widget.points}");
//     print("Réponses correctes: ${widget.correctAnswers}");
//     print("Réponses incorrectes: ${widget.incorrectAnswers}");

//     method() {
//       if (widget.type == "evaluation") {
//         return goToStep4();
//       } else if (widget.type == "cours") {
//         return goToMenu();
//       }
//     }

//     return Scaffold(
//         backgroundColor: UtilsColors.backgroundColor,
//         body: ResultGame(
//           niveau: widget.niveau,
//           onPressed: method(),
//           temps: widget.temps,
//           cauris: widget.points.toString(),
//           CorrectAnswer: widget.correctAnswers,
//           InCorrectAnswer: widget.incorrectAnswers,
//         ));
//   }
// }
