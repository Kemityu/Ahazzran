import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:app/models/cours_output_model.dart';
import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/vues/screens/auth/inscription/step4_niveau.dart';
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
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class Exercicee extends StatefulWidget {
    dynamic cour;
    int idChap;
  Exercicee({super.key, required this.cour, required this.idChap});
  @override
  _Step3_evaluationt createState() => _Step3_evaluationt();
}

class _Step3_evaluationt extends State<Exercicee>
    with EvaluationApiService, NiveauApiService {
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
  int _secondsSendData = 0;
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

  // Future<void> fetchData() async {
  //   setState(() {
  //     isLoading = true;
  //   });
  //   //await requestPermissions();
  //   await getEvaluation(widget.langue).then((res) async {
  //     evaluations = res;
  //     //print(res);
  //     await Future.delayed(const Duration(milliseconds: 500));
  //     if (evaluations != null && evaluations!.isNotEmpty) {
  //       setState(() {
  //         etapes = evaluations!.length;
  //         currentEvaluationIndex = 0;
  //         currentEvaluation = evaluations![currentEvaluationIndex].response;
  //       });
  //     }
  //   }).whenComplete(() {
  //     setState(() {
  //       isLoading = false;
  //     });
  //   });
  // }


  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
    });

    await getCours(LocalStorage.getLangueId(), widget.idChap , "exercice").then((res) async {
      cours = res; 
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
                    Provider.of<Notifier>(context, listen: false).selectedBoxId
              }
            };
            // final myObject = {'key': 'value'};
            // final jsonString = jsonEncode(myObject);
            // SharedPreferences prefs = await SharedPreferences.getInstance();
            // prefs.setString('myObject', jsonString);

            setState(() {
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
                "contenuLangueId": currentEvaluation!.contenuLangueId,
                "dictionnaireId":
                    Provider.of<Notifier>(context, listen: false).selectedBoxId,
              },
            };
            print(
                "contenuLangueId: ${Provider.of<Notifier>(context, listen: false).selectedBoxId}");
            print("dictionnaireId: ${currentEvaluation!.dictionnaireId}");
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
            print(
                "contenuLangueId: ${Provider.of<Notifier>(context, listen: false).selectedBoxId}");
            print("dictionnaireId: ${currentEvaluation!.dictionnaireId}");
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
      Provider.of<Notifier>(context, listen: false).actived(-7);
      Provider.of<Notifier>(context, listen: false)
          .setRecordingCompleted(false);
      Provider.of<Notifier>(context, listen: false)
          .renitializeMotImageSelected();
      Provider.of<Notifier>(context, listen: false).renitializeMotSonSelected();
      Provider.of<Notifier>(context, listen: false).filePathChange('');

      final Data = {"coursId": 1, "data": dataToSend};
      print(jsonEncode(Data));
      setState(() {
        isLoading = true;
      });
      await getNiveauTestEvaluation(jsonEncode(Data), filePath, "exercice", LocalStorage.getUserId(), LocalStorage.getLangueId())
          .then((res) async {
        _timer = Timer.periodic(Duration(seconds: 1), (timer) {
          if (mounted) {
            setState(() {
              _secondsSendData++;
            });
          }
        });
        final prefs = await SharedPreferences.getInstance();
        niveau = res;
        prefs.setString('niveauId', niveau.niveauId.toString());
        await Future.delayed(const Duration(milliseconds: 500));
        if (niveau != null) {
          var des = niveau.nom ?? '';
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
                builder: (context) => Step4_Niveau(
                      niveau: des,
                      temps: _seconds - _secondsSendData,
                      points: niveau.points,
                      correctAnswers: niveau.correctAnswers,
                      incorrectAnswers: niveau.incorrectAnswers,
                      type: "exercice",
                    )),
          );
        }
      }).whenComplete(() {
        setState(() {
          isLoading = false;
        });
      });
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _seconds++;
        });
      }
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

  @override
  Widget build(BuildContext context) {
    return Consumer<Notifier>(builder: (context, notifier, child) {
      return Scaffold(
          backgroundColor: UtilsColors.backgroundColor,
          body: isLoading
              ? ApiLoaderUI(text: "Chargement en courrs...")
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
                              child: Container(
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
                          )),
                          const SizedBox(height: 30),
                          Text(
                            currentEvaluation!
                                .nomQuiz, //'${evaluations!.length}',
                            style: TextStyle(
                              fontFamily: 'MontserratA',
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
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
                              //margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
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
                                    onPressed: nextStep,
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
                    ],
                  ),
                ));
    });
  }

  Widget _buildQuizComponent() {
    if (currentEvaluation?.codeTemplate == "TEMP1" ||
        currentEvaluation?.codeTemplate == "TEMP2") {
      List<MotsForCour> propositions = currentEvaluation!.motLanguesForCours ?? [];
      if (propositions.isEmpty) {
        propositions = currentEvaluation!.motsFrDtosForCours ?? [];
      }
      return Template1(
        correctAudio: currentEvaluation!.correctAudio ?? '',
        propositions: [],
        correctMotLangue: currentEvaluation!.correctMotLangue ??
            currentEvaluation!.motFrancais ??
            '',
        proposition1: propositions,
      );
    } else if (currentEvaluation?.codeTemplate == "TEMP3") {
      return Template3(
        enonce: currentEvaluation!.enonce ?? '',
        audio: currentEvaluation!.audio ?? '',
      );
    } else if (currentEvaluation?.codeTemplate == "TEMP4") {
      return Template4(
        key: secondComponentKey,
        motLangues: currentEvaluation!.motLangues ?? [],
        picture: currentEvaluation!.picture ?? [],
      );
    } else if (currentEvaluation?.codeTemplate == "TEMP5") {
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
