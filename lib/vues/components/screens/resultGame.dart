import '../result.dart';
import '../../stateManagement/changeNotifier.dart';
import '../../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lottie/lottie.dart';

class ResultGame extends StatelessWidget {
  final String niveau;
  final String cauris;
  final VoidCallback onPressed;
  final int temps;
  final int CorrectAnswer;
  final int InCorrectAnswer;
  ResultGame(
      {super.key,
      required this.niveau ,
      required this.cauris,
      required this.onPressed,
      required this.temps, required this.CorrectAnswer, 
      required this.InCorrectAnswer});

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    String minutesStr = minutes.toString().padLeft(2, '0');
    String secondsStr = remainingSeconds.toString().padLeft(2, '0');
    return "$minutesStr:$secondsStr";
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return ChangeNotifierProvider(
        create: (context) => Notifier(),
        child: Scaffold(
            body: Container(
                color: UtilsColors.backgroundColor,
                child: Center(
                    child: Column(children: [
                  Stack(alignment: AlignmentDirectional.center, children: [
                    SizedBox(
                      height: screenHeight * 0.2,
                    ),
                    Lottie.asset('assets/animations/resultAnimation.json',
                        height: screenHeight * 0.2),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      child: Text(
                        niveau, //'${evaluations!.length}',
                        style: TextStyle(
                          fontFamily: 'MontserratA',
                          fontWeight: FontWeight.w900,
                          fontSize: 28,
                          color: UtilsColors.green,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ]),
                  Container(
                    width: screenWidth * 0.45,
                    //height: 150,
                    //color: Colors.black,
                    child: Image.asset('assets/imgs/jeunegarcon.png'),
                  ),
                  Expanded(
                      child: Container(
                    padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
                    // color: Colors.red,
                    child: Column(
                      children: [
                        Text(
                          "Statistiques",
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w300,
                              color: UtilsColors.black,
                              fontSize: 16),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: screenWidth * 1, //MediaQuery.of(context).size.width,
                          child: Center(
                            child: Row(
                              children: [
                                Result(
                                  titre: "Temps",
                                  color: UtilsColors.myOrange,
                                  content: formatTime(temps),
                                ),
                                SizedBox(
                                  width: screenWidth * 0.03,
                                ),
                                Result(
                                  titre: "Corrects",
                                  color: UtilsColors.green,
                                  content: CorrectAnswer.toString(),
                                ),
                                SizedBox(
                                  width: screenWidth * 0.03,
                                ),
                                Result(
                                  titre: "Incorrects",
                                  color: UtilsColors.red,
                                  content: InCorrectAnswer.toString(),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: screenHeight * 0.02,
                        ),
                        Text(
                          "Recompenses",
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w300,
                              color: UtilsColors.black,
                              fontSize: 16),
                        ),
                        SizedBox(
                          height: screenHeight * 0.02,
                        ),
                        Result(
                          content: cauris,
                          width: screenWidth * 0.4,
                          height: screenHeight * 0.12,
                        )
                      ],
                    ),
                  )),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shadowColor: const Color.fromARGB(0, 173, 22, 22),
                          backgroundColor: UtilsColors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          minimumSize: const Size(250, 50),
                        ),
                        onPressed: onPressed,
                        child: Text(
                          "Continuer",
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w700,
                              color: UtilsColors.white,
                              fontSize: 18),
                        ),
                      ),
                    ),
                  )
                ])))));
  }
}
