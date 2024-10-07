import 'dart:convert';
import 'dart:typed_data';

import 'package:app/services/ui/apiLoder.dart';
import 'package:app/vues/screens/auth/inscription/step2_descrption.dart';

import '../../../../models/langue_output_model.dart';
import '../../../../services/dataServices/langue_api_service.dart';
import 'step3_evaluation.dart';
import 'step4_niveau.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Step1_SelectLangue extends StatefulWidget {
  Step1_SelectLangue({super.key});

  @override
  _Step1_SelectLangue createState() => _Step1_SelectLangue();
}

class _Step1_SelectLangue extends State<Step1_SelectLangue>
    with LangueApiService {
  List<LangueOutputModel> langues = [];
  String? selectedLaguage;
  final ScrollController _controller = ScrollController();
  int? selectedContainerIndex = 100;
  late bool isLoading;

  @override
  void initState() {
    super.initState();
    isLoading = false;
    onInit();
  }

  onInit() async {
    // Récupérer la liste des langues depuis le service API
    setState(() {
      isLoading = true;
    });
    await listeLangue().then((res) {
      setState(() {
        langues = res.map((langue) {
          langue.nom = langue.nom?.toUpperCase();
          Uint8List utf8Bytes =
              utf8.encode(langue.nom ?? ''); // Encodage en UTF-8
          langue.nom = utf8.decode(
              utf8Bytes); // Convertir de nouveau en String depuis les octets UTF-8
          return langue;
        }).toList();
      });
    }).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    });
  }

  void onContainerSelected(int index) {
    setState(() {
      selectedContainerIndex = index;
    });
    saveSelectedLanguage(
        langues[index].nom, langues[index].langueId.toString());
  }

  Future<void> saveSelectedLanguage(String? language, String langueId) async {
    final prefs = await SharedPreferences.getInstance();
    selectedLaguage = language;
    var langueIdd = langueId;
    await prefs.setString('selected_language', language ?? '');
    await prefs.setString('langueId', langueIdd);
    print(
        'Langue sauvegardée : $language et son ID est : $langueIdd'); // Ajouté pour vérifier la sauvegarde
  }

  goToStep2() {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => Step2_Description()));
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return ChangeNotifierProvider(
        create: (context) => Notifier(),
        child: Scaffold(
            backgroundColor: UtilsColors.backgroundColor,
            body: isLoading
                ? ApiLoaderUI(text: "Chargement en cours...")
                : Container(
                    color: UtilsColors.backgroundColor,
                    child: Column(children: [
                      Container(
                          height: screenHeight * 0.209,
                          child: Stack(children: [
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: Image.asset(
                                "assets/imgs/fig2.png",
                                width: screenWidth,
                              ),
                            ),
                            Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  height: screenHeight * 0.2,
                                  padding: EdgeInsets.fromLTRB(45, 60, 45, 0),
                                  child: Text(
                                    'Inscription',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.w700,
                                        color: UtilsColors.white,
                                        fontSize: 32),
                                  ),
                                ))
                          ])),
                      Expanded(
                          child: Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 50, horizontal: 30),
                        // color: Colors.red,
                        child: Column(
                          children: [
                            Text(
                              'Quelle langue voulez vous apprendre ?',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.w300,
                                  color: UtilsColors.black,
                                  fontSize: 14),
                            ),
                            SizedBox(
                              height: screenHeight * 0.1,
                            ),
                            Expanded(
                              child: RawScrollbar(
                                controller: _controller,
                                thickness: 5.0,
                                radius: Radius.circular(20.0),
                                thumbColor: UtilsColors.black,
                                child: SingleChildScrollView(
                                  controller: _controller,
                                  scrollDirection: Axis.vertical,
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    children:
                                        langues.asMap().entries.map((entry) {
                                      int i = entry.key;
                                      var langue = entry.value;
                                      return Consumer<Notifier>(
                                        builder: (context, counter, child) {
                                          return GestureDetector(
                                              onTap: () =>
                                                  onContainerSelected(i),
                                              child: Container(
                                                child: Container(
                                                  width: screenWidth * 1,
                                                  height: screenHeight * 0.06,
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  margin: const EdgeInsets.only(
                                                      bottom: 10),
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 5,
                                                      horizontal: 12),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        selectedContainerIndex ==
                                                            i ? UtilsColors.myBlue : Colors.transparent,
                                                    border: Border.all(
                                                      color:
                                                          selectedContainerIndex ==
                                                                  i
                                                              ? UtilsColors
                                                                  .myBlue
                                                              : UtilsColors
                                                                  .black40,
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: Text(
                                                    langue.nom ?? "",
                                                    textAlign: TextAlign.left,
                                                    style: TextStyle(
                                                        fontFamily:
                                                            'Montserrat',
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color:selectedContainerIndex ==
                                                                  i
                                                              ? UtilsColors
                                                                  .white
                                                              : UtilsColors
                                                                  .black,
                                                        fontSize: 17),
                                                  ),
                                                ),
                                              ));
                                        },
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ),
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
                              backgroundColor: UtilsColors.myBlue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              minimumSize: const Size(250, 50),
                            ),
                            onPressed: selectedContainerIndex != null
                                ? goToStep2
                                : null,
                            child: Text(
                              "Continuer",
                              style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.w700,
                                  color: selectedContainerIndex != 100
                                      ? UtilsColors.white
                                      : UtilsColors.white40,
                                  fontSize: 18),
                            ),
                          ),
                        ),
                      )
                    ]))));
  }
}
