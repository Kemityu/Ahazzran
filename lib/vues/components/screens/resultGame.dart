import '../result.dart';
import '../../stateManagement/changeNotifier.dart';
import '../../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ResultGame extends StatelessWidget {
  final String niveau;
  final VoidCallback onPressed;
  final int temps;
  ResultGame({super.key, this.niveau = "null", required this.onPressed,required this.temps});

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    String minutesStr = minutes.toString().padLeft(2, '0');
    String secondsStr = remainingSeconds.toString().padLeft(2, '0');
    return "$minutesStr:$secondsStr";
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context) => Notifier(),
        child: Scaffold(
            body: Container(
                color: UtilsColors.backgroundColor,
                child: Column(children: [
                  Container(
                    margin: EdgeInsets.only(top: 50),
                    color: UtilsColors.black,
                    width: 180,
                    height: 180,
                  ),
                  SizedBox(
                    height: 70,
                  ),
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
                  Expanded(
                      child: Container(
                    padding: EdgeInsets.symmetric(vertical: 50, horizontal: 30),
                    // color: Colors.red,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 70,
                        ),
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
                          width: 290, //MediaQuery.of(context).size.width,
                          child: Center(
                            child: Row(
                              children: [
                                Result(
                                  titre: "Temps",
                                  color: UtilsColors.myOrange,
                                  content: formatTime(temps),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Result(
                                  titre: "Corrects",
                                  color: UtilsColors.green,
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Result(
                                  titre: "Incorrects",
                                  color: UtilsColors.red,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 15,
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
                          height: 15,
                        ),
                        Result(
                          width: 120,
                          height: 100,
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
                ]))));
  }
}
