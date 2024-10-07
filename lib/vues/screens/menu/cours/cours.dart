import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:app/models/cours_output_model.dart';
import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/vues/screens/auth/inscription/step4_niveau.dart';
import 'package:app/vues/screens/home.dart';
import 'package:app/vues/screens/menu/cours/response.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../models/evaluation_output_model.dart';
import '../../../../models/niveau_output_model.dart';
import '../../../../services/dataServices/evalutation_api_service.dart';
import '../../../../services/dataServices/niveau_api_service.dart';
import '../../../../services/ui/apiLoder.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../components/screens/templates/template1.dart';
import '../../../components/screens/templates/template3.dart';
import '../../../components/screens/templates/template4.dart';
import '../../../components/screens/templates/template5.dart';
import '../../../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';

class Cours extends StatefulWidget {
  dynamic cour;
  Cours({super.key, required this.cour});
  @override
  _Cours createState() => _Cours();
}

class _Cours extends State<Cours> with EvaluationApiService, NiveauApiService {
  List<CoursOutputModel>? cours;
  late NiveauOutputModel niveau;
  Coursss? currentEvaluation;

  bool isLoading = true;
  int currentEvaluationIndex = 0;
  int etapes = 0;
  bool val = false;
  String result = "";
  final dataToSend = [];
  int _seconds = 0;
  Timer? _timer;

  final GlobalKey<Template4State> secondComponentKey =
      GlobalKey<Template4State>();
  final GlobalKey<Template5State> tertiaryComponentKey =
      GlobalKey<Template5State>();

  void _callChildFunction() {
    secondComponentKey.currentState?.select();
    tertiaryComponentKey.currentState?.select();
  }

  @override
  void initState() {
    super.initState();
    fetchData();
    _startTimer();
  }

// Future<void> requestPermissions() async {
//     await [
//       Permission.microphone,
//       Permission.storage
//     ].request();
//   }

  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
    });

    await getCours(LocalStorage.getLangueId(), widget.cour.courId, "cours")
        .then((res) async {
      cours = res; // cours est maintenant une liste de ChapitreOutputModel

      await Future.delayed(const Duration(milliseconds: 500));

      if (cours != null && cours!.isNotEmpty) {
        setState(() {
          etapes = cours!.length;
          currentEvaluationIndex = 0;
          currentEvaluation = cours![currentEvaluationIndex].response;
        });
      }
    }).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    });
  }

  void showCustomModalBottomSheet() {
    showCupertinoModalBottomSheet(
      context: context,
      builder: (context) => ResponseAfterCheckAnswer(
          isCorrect: "echec", correctAnswer: "nouvbzfbj", toContinue: nextStep),
    );
  }

  void nextStep() async {
    int selectedBoxIndex =
        Provider.of<Notifier>(context, listen: false).selectedBoxIndex;
    bool oneIsSelcted =
        Provider.of<Notifier>(context, listen: false).oneIsSelcted;
    bool allIsSelcted =
        Provider.of<Notifier>(context, listen: false).allIsSelcted;
    bool isRecordingCompleted =
        Provider.of<Notifier>(context, listen: false).isRecordingCompleted;
    String filePath = Provider.of<Notifier>(context, listen: false).filePath;
    File audioFile = File("");

    if (currentEvaluationIndex + 1 != cours!.length) {
      switch (currentEvaluation!.codeTemplate) {
        case "TEMP1":
          if (selectedBoxIndex != 100) {
            Provider.of<Notifier>(context, listen: false).actived(100);
            final temp1Data = {
              // haby.kante@orange.com
              "templateId": currentEvaluation!.templateId,
              "reponses": {
                "contenuLangueId": currentEvaluation!.contenuLangueId,
                "dictionnaireId":
                    Provider.of<Notifier>(context, listen: false).selectedBoxId,
              }
            };
            setState(() {
              // result = "echec";
              currentEvaluationIndex++;
              currentEvaluation = cours![currentEvaluationIndex].response;
              dataToSend.add(temp1Data);
            });
          } else {
            print("Ce n'est pas 100");
          }
          break;
        case "TEMP2":
          if (selectedBoxIndex != 100) {
            Provider.of<Notifier>(context, listen: false).actived(100);
            final temp2Data = {
              "templateId": currentEvaluation!.templateId,
              "reponses": {
                "dictionnaireId":
                    Provider.of<Notifier>(context, listen: false).selectedBoxId,
                "contenuLangueId": currentEvaluation!.contenuLangueId,
              },
            };
            // print(
            //     "contenuLangueId: ${Provider.of<Notifier>(context, listen: false).selectedBoxId}");
            // print("dictionnaireId: ${currentEvaluation!.dictionnaireId}");
            setState(() {
              currentEvaluationIndex++;
              currentEvaluation = cours![currentEvaluationIndex].response;
              dataToSend.add(temp2Data);
            });
          }
          break;
        case "TEMP3":
          if (isRecordingCompleted) {
            Provider.of<Notifier>(context, listen: false)
                .setRecordingCompleted(false);
            if (filePath.isNotEmpty) {
              audioFile = File(filePath);
            }
            final temp3Data = {
              "templateId": currentEvaluation!.templateId,
              "contenuLangueId": currentEvaluation!.contenuLangueId,
              "audioFile": audioFile,
            };
            setState(() {
              currentEvaluationIndex++;
              currentEvaluation = cours![currentEvaluationIndex].response;
              //dataToSend.add(temp3Data);
            });
          }
          break;
        case "TEMP4":
          if (allIsSelcted == true) {
            Provider.of<Notifier>(context, listen: false)
                .setAllIsSelcted(false);
            Provider.of<Notifier>(context, listen: false)
                .setOneIsSelcted(false);
            final temp4Data = {
              "templateId": currentEvaluation!.templateId,
              "reponses": Provider.of<Notifier>(context, listen: false)
                  .motImageSelected()
            };
            setState(() {
              currentEvaluationIndex++;
              currentEvaluation = cours![currentEvaluationIndex].response;
              dataToSend.add(temp4Data);
            });
          } else if (oneIsSelcted == true && allIsSelcted == false) {
            Provider.of<Notifier>(context, listen: false)
                .setOneIsSelcted(false);
            _callChildFunction();
          } else {
            print("Ce n'est pas 104");
          }
          break;
        case "TEMP5":
          if (allIsSelcted == true) {
            Provider.of<Notifier>(context, listen: false)
                .setAllIsSelcted(false);
            Provider.of<Notifier>(context, listen: false)
                .setOneIsSelcted(false);
            final temp5Data = {
              "templateId": currentEvaluation!.templateId,
              "reponses":
                  Provider.of<Notifier>(context, listen: false).motSonSelected()
            };
            setState(() {
              currentEvaluationIndex++;
              currentEvaluation = cours![currentEvaluationIndex].response;
              dataToSend.add(temp5Data);
            });
          } else if (oneIsSelcted == true && allIsSelcted == false) {
            Provider.of<Notifier>(context, listen: false)
                .setOneIsSelcted(false);
            _callChildFunction();
          } else {
            print("Ce n'est pas 105");
          }
          break;
        default:
          break;
      }
    } else {
      switch (currentEvaluation!.codeTemplate) {
        case "TEMP1":
          if (selectedBoxIndex != 100) {
            Provider.of<Notifier>(context, listen: false).actived(100);
            final temp1Data = {
              "templateId": currentEvaluation!.templateId,
              "reponses": {
                "contenuLangueId": currentEvaluation!.contenuLangueId,
                "dictionnaireId":
                    Provider.of<Notifier>(context, listen: false).selectedBoxId
              }
            };
            // final myObject = {'key': 'value'};
            // final jsonString = jsonEncode(myObject);
            // SharedPreferences prefs = await SharedPreferences.getInstance();
            // prefs.setString('myObject', jsonString);

            setState(() {
              dataToSend.add(temp1Data);
            });
          }
          break;
        case "TEMP2":
          if (selectedBoxIndex != 100) {
            Provider.of<Notifier>(context, listen: false).actived(100);
            final temp2Data = {
              "templateId": currentEvaluation!.templateId,
              "reponses": {
                "contenuLangueId": currentEvaluation!.contenuLangueId,
                "dictionnaireId":
                    Provider.of<Notifier>(context, listen: false).selectedBoxId,
              },
            };
            // print(
            //     "contenuLangueId: ${Provider.of<Notifier>(context, listen: false).selectedBoxId}");
            // print("dictionnaireId: ${currentEvaluation!.dictionnaireId}");
            setState(() {
              dataToSend.add(temp2Data);
            });
          }
          break;
        case "TEMP3":
          if (isRecordingCompleted) {
            Provider.of<Notifier>(context, listen: false)
                .setRecordingCompleted(false);
            if (filePath.isNotEmpty) {
              audioFile = File(filePath);
            }
            final temp3Data = {
              "templateId": currentEvaluation!.templateId,
              "contenuLangueId": currentEvaluation!.contenuLangueId,
              "audioFile": audioFile,
            };
            setState(() {
              //dataToSend.add(jsonEncode(temp3Data));
            });
          }
          break;
        case "TEMP4":
          if (allIsSelcted == true) {
            Provider.of<Notifier>(context, listen: false)
                .setAllIsSelcted(false);
            Provider.of<Notifier>(context, listen: false)
                .setOneIsSelcted(false);
            final temp4Data = {
              "templateId": currentEvaluation!.templateId,
              "reponses": Provider.of<Notifier>(context, listen: false)
                  .motImageSelected()
            };
            setState(() {
              dataToSend.add(temp4Data);
            });
          } else if (oneIsSelcted == true && allIsSelcted == false) {
            Provider.of<Notifier>(context, listen: false)
                .setOneIsSelcted(false);
            _callChildFunction();
          }
          break;
        case "TEMP5":
          if (allIsSelcted == true) {
            Provider.of<Notifier>(context, listen: false)
                .setAllIsSelcted(false);
            Provider.of<Notifier>(context, listen: false)
                .setOneIsSelcted(false);
            final temp5Data = {
              "templateId": currentEvaluation!.templateId,
              "reponses":
                  Provider.of<Notifier>(context, listen: false).motSonSelected()
            };
            setState(() {
              dataToSend.add(temp5Data);
            });
          } else if (oneIsSelcted == true && allIsSelcted == false) {
            Provider.of<Notifier>(context, listen: false)
                .setOneIsSelcted(false);
            _callChildFunction();
          }
          break;
        default:
          break;
      }
      Provider.of<Notifier>(context, listen: false).actived(100);
      Provider.of<Notifier>(context, listen: false)
          .setRecordingCompleted(false);
      Provider.of<Notifier>(context, listen: false)
          .renitializeMotImageSelected();
      Provider.of<Notifier>(context, listen: false).renitializeMotSonSelected();
      Provider.of<Notifier>(context, listen: false).filePathChange('');

      final Data = {"coursId": widget.cour.coursId!, "data": dataToSend};
      // print(jsonEncode(Data));
      setState(() {
        isLoading = true;
      });
      await getNiveauTestEvaluation(jsonEncode(Data), filePath, "cours",
              LocalStorage.getUserId(), LocalStorage.getLangueId())
          .then((res) async {
        final prefs = await SharedPreferences.getInstance();
        niveau = res;
        print(niveau.nom);
        print(" l'Id apprenant : ${LocalStorage.getUserId()} et  ${LocalStorage.getLangueId()}");
        prefs.setString('niveauId', niveau.niveauId.toString());
        await Future.delayed(const Duration(milliseconds: 500));
        var des = niveau.nom ?? '';
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
              builder: (context) => Step4_Niveau(
                    niveau: des,
                    temps: _seconds,
                    points: niveau.points,
                    correctAnswers: niveau.correctAnswers,
                    incorrectAnswers: niveau.incorrectAnswers,
                    type: "cours",
                  )),
        );
      }).whenComplete(() {
        setState(() {
          isLoading = false;
        });
      });
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    String minutesStr = minutes.toString().padLeft(2, '0');
    String secondsStr = remainingSeconds.toString().padLeft(2, '0');
    return "$minutesStr:$secondsStr";
  }

  String tessttt() {
    switch (currentEvaluation!.codeTemplate) {
      case "TEMP1":
        return currentEvaluation!.motsFrDtosForCours!
            .firstWhere((item) => item.correct == true)
            .mot;
      case "TEMP2":
        return currentEvaluation!.motLanguesForCours!
            .firstWhere((item) => item.correct == true)
            .mot;
      case "TEMP3":
        return "";
      case "TEMP4":
        return "";
      case "TEMP5":
        return "";
      default:
        return "";
    }
  }

  String tesstt() {
    switch (currentEvaluation!.codeTemplate) {
      case "TEMP1":
        var idSelect =
            Provider.of<Notifier>(context, listen: false).selectedBoxId;
        var val = currentEvaluation!.motsFrDtosForCours!
            .firstWhere((item) => item.id == idSelect);
        result = val.correct ? "succes" : "echec";
        Provider.of<Notifier>(context, listen: false).setCorrectAnswer(
            currentEvaluation!.motsFrDtosForCours!
                .firstWhere((item) => item.correct == true)
                .mot);
        return result;
      case "TEMP2":
        var idSelect =
            Provider.of<Notifier>(context, listen: false).selectedBoxId;
        var val = currentEvaluation!.motLanguesForCours!
            .firstWhere((item) => item.id == idSelect);
        result = val.correct ? "succes" : "echec";
        return result;
      case "TEMP3":
        return "";
      case "TEMP4":
        return "";
      case "TEMP5":
        return "";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Notifier>(builder: (context, notifier, child) {
      return Scaffold(
          backgroundColor: UtilsColors.backgroundColor,
          body: isLoading
              ? ApiLoaderUI(text: "Tu es prêt ?")
              : Center(
                  child: Stack(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            height: 80,
                          ),
                          Center(
                              child: Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        backgroundColor: UtilsColors.myBlue,
                                        contentPadding: EdgeInsets.all(15),
                                        content: Expanded(
                                          child: Container(
                                            width: 150,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Confirmation',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontFamily: 'Montserrat',
                                                    fontWeight: FontWeight.w700,
                                                    color: UtilsColors.white,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 7,
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 3,
                                                  color: UtilsColors.white,
                                                ),
                                                SizedBox(height: 20),
                                                Center(
                                                  child: Text(
                                                    'Êtes-vous sûr de vouloir quitter?',
                                                    style: TextStyle(
                                                      fontFamily: 'Montserrat',
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: UtilsColors.white,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 25,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    ElevatedButton(
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                        backgroundColor:
                                                            UtilsColors.white,
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                      ),
                                                      onPressed: () {
                                                        Navigator.of(context)
                                                            .pop();
                                                      },
                                                      child: Text(
                                                        'Non',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'Montserrat',
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: UtilsColors
                                                              .myBlue,
                                                          fontSize: 18,
                                                        ),
                                                        textAlign:
                                                            TextAlign.right,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    ElevatedButton(
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                        backgroundColor:
                                                            UtilsColors
                                                                .myOrange,
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                      ),
                                                      onPressed: () {
                                                        Navigator.of(context)
                                                            .pop(); // Ferme le dialog
                                                        Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        Homeview()));
                                                      },
                                                      child: Text(
                                                        'Confirmer',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'Montserrat',
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color:
                                                              UtilsColors.white,
                                                          fontSize: 18,
                                                        ),
                                                        textAlign:
                                                            TextAlign.right,
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        // actions: <Widget>[
                                        //   TextButton(
                                        //     child: Text("Annuler"),
                                        //     onPressed: () {
                                        //       Navigator.of(context)
                                        //           .pop(); // Ferme le dialog
                                        //     },
                                        //   ),
                                        //   TextButton(
                                        //     child: Text("Oui"),
                                        //     onPressed: () {
                                        //       Navigator.of(context)
                                        //           .pop(); // Ferme le dialog
                                        //       Navigator.push(
                                        //         context,
                                        //         MaterialPageRoute(
                                        //           builder: (context) =>
                                        //               Homeview(),
                                        //         ),
                                        //       );
                                        //     },
                                        //   ),
                                        // ],
                                      );
                                    },
                                  );
                                },
                                icon: const Icon(Icons.arrow_back),
                                iconSize: 30,
                              ),
                              Container(
                                width: 300,
                                child: LinearPercentIndicator(
                                  width: 300,
                                  lineHeight: 14.0,
                                  percent:
                                      currentEvaluationIndex / cours!.length,
                                  backgroundColor: Colors.grey,
                                  progressColor: UtilsColors.green,
                                  barRadius: Radius.circular(5),
                                ),
                              ),
                            ],
                          )),
                          const SizedBox(height: 30),
                          Text(
                            currentEvaluation!
                                .nomQuiz, //'${evaluations!.length}',
                            style: TextStyle(
                              fontFamily: 'MontserratA',
                              fontWeight: FontWeight.w500,
                              fontSize: 22,
                              color: UtilsColors.black,
                            ),
                          ),
                          const SizedBox(height: 30),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(50.0),
                                  topRight: Radius.circular(50.0),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.25),
                                    blurRadius: 30,
                                  ),
                                ],
                              ),
                              width: MediaQuery.of(context).size.width,
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: <Widget>[
                                  //Template3(enonce: "enonce", audio: "audio"),
                                  _buildQuizComponent(),
                                  //if(currentEvaluation!.nomQuiz != "Associer un mot a un son" && currentEvaluation!.nomQuiz != "Associer un mot a son image")
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: UtilsColors
                                          .green, // Utils.secondaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      minimumSize: const Size(250, 50),
                                    ),
                                    onPressed: () {
                                      notifier.setAnswer(true);
                                    },
                                    child: Text(
                                      (currentEvaluationIndex + 1) !=
                                              cours!.length
                                          ? 'Continuer'
                                          : 'Terminer',
                                      style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontWeight: FontWeight.w700,
                                          color: notifier.selectedBoxIndex !=
                                                      100 ||
                                                  notifier.oneIsSelcted ||
                                                  notifier.allIsSelcted ||
                                                  notifier.isRecordingCompleted
                                              ? UtilsColors.white
                                              : UtilsColors.white40,
                                          fontSize: 18),
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (notifier.answer)
                        ResponseAfterCheckAnswer(
                            isCorrect: tesstt(),
                            correctAnswer: tessttt(),
                            toContinue: nextStep),
                    ],
                  ),
                ));
    });
  }

  Widget _buildQuizComponent() {
    if (currentEvaluation!.codeTemplate == "TEMP1" ||
        currentEvaluation!.codeTemplate == "TEMP2") {
      List<MotsForCour> propositions =
          currentEvaluation!.motsFrDtosForCours ?? [];
      if (propositions.isEmpty) {
        propositions = currentEvaluation!.motLanguesForCours ?? [];
      }
      // print(currentEvaluation!.codeTemplate);
      return Template1(
        correctAudio: currentEvaluation!.correctAudio ?? '',
        propositions: [],
        correctMotLangue: currentEvaluation!.correctAudio == ""
            ? currentEvaluation!.motFrancais!
            : currentEvaluation!.correctMotLangue!,
        proposition1: propositions,
      );
    } else if (currentEvaluation!.codeTemplate == "TEMP3") {
      return Template3(
        enonce: currentEvaluation!.enonce ?? '',
        audio: currentEvaluation!.audio ?? '',
      );
    } else if (currentEvaluation!.codeTemplate == "TEMP4") {
      return Template4(
        key: secondComponentKey,
        motLangues: currentEvaluation!.motLangues ?? [],
        picture: currentEvaluation!.picture ?? [],
      );
    } else if (currentEvaluation!.codeTemplate == "TEMP5") {
      return Template5(
        key: tertiaryComponentKey,
        motLangues: currentEvaluation!.motLangues ?? [],
        audios: currentEvaluation!.audios ?? [],
      );
    } else {
      return const DefaultComponent();
    }
  }
}

class DefaultComponent extends StatelessWidget {
  const DefaultComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Aucun quiz correspondant trouvé.'));
  }
}
