import 'package:app/models/chapitre_output_model.dart';
import 'package:app/services/dataServices/auth_api_service.dart';
import 'package:app/services/dataServices/chapitre_api_service.dart';
import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/services/ui/apiLoder.dart';
import 'package:app/vues/screens/menu/allChapiter.dart';
import 'package:app/vues/screens/menu/cours/cours.dart';
import 'package:app/vues/screens/menu/popupCours.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:speech_bubble/speech_bubble.dart';

class MenuView extends StatefulWidget {
  MenuView({super.key});

  _MenuView createState() => _MenuView();
}

class _MenuView extends State<MenuView>
    with AuthApiService, ChapitreApiService, SingleTickerProviderStateMixin {
  late bool isLoading = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  late List<ChapitreOutputModel> listeChapitreCours = [];
  late int indexChapCurrent = 0;
  late String langue = "langue";
  late int cauris = -1;
  late ChapitreOutputModel chapCurrent = ChapitreOutputModel(
    chapId: 0,
    nomChapitre: "nomChapitre",
    codeChapitre: '654',
    estTermine: false,
    enCours: false,
    exercice: Exercice(
      exerciceId: 1,
      estTermine: false,
      enCours: false,
    ),
    cours: [
      Cour(
        coursId: 1,
        nomCours: "nomCours",
        estTermine: false,
        enCours: false,
      ),
      Cour(
        coursId: 5,
        nomCours: "nomCours",
        estTermine: false,
        enCours: false,
      ),
    ],
  );
  @override
  void initState() {
    super.initState();
    onInit();
    // Configuration de l'AnimationController
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _animation =
        Tween<double>(begin: -120.0, end: -80.0).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller
        .dispose(); // Libérer l'animation quand elle n'est plus nécessaire
    super.dispose();
  }

  onInit() async {
    setState(() {
      isLoading = true;
    });

    try {
      print(LocalStorage.getUserId());
      var infos = await getInfos({
        "langueId": LocalStorage.getLangueId().toString(),
        "apprenantId": LocalStorage.getUserId().toString()
      });
      var value = await listechapitre();
      setState(() {
        listeChapitreCours = value;
        langue = infos.langue;
        cauris = infos.recompense;
      });
      // print(listeChapitreCours.length + 1);
    } catch (error) {
      print("error: $error");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Widget buildVue(Exercice ex) {
    return Column(
      children: [
        ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: 10),
            itemCount: chapCurrent.cours.length,
            itemBuilder: (BuildContext context, index) {
              if (index == 0) {
                return Align(
                    alignment: Alignment.center,
                    child: Cours(index % 2 == 0, chapCurrent.cours[index]));
              } else if (index == listeChapitreCours.length - 1) {
                if (index % 2 == 0) {
                  return Row(
                    children: [
                      Image.asset(
                        'assets/imgs/case1.png',
                        width: 80,
                      ),
                      Expanded(child: SizedBox()),
                      Align(
                          alignment: Alignment.centerRight,
                          child:
                              Cours(index % 2 == 0, chapCurrent.cours[index])),
                    ],
                  );
                } else {
                  return Row(
                    children: [
                      Align(
                          alignment: Alignment.centerLeft,
                          child:
                              Cours(index % 2 == 0, chapCurrent.cours[index])),
                      Expanded(child: SizedBox()),
                      Image.asset(
                        'assets/imgs/case1.png',
                        width: 80,
                      ),
                    ],
                  );
                }
              } else {
                if (index % 2 == 0) {
                  return Row(
                    children: [
                      Image.asset(
                        'assets/imgs/case1.png',
                        width: 80,
                      ),
                      Expanded(child: SizedBox()),
                      Align(
                          alignment: Alignment.centerRight,
                          child:
                              Cours(index % 2 == 0, chapCurrent.cours[index])),
                    ],
                  );
                } else {
                  return Row(
                    children: [
                      Align(
                          alignment: Alignment.centerLeft,
                          child:
                              Cours(index % 2 == 0, chapCurrent.cours[index])),
                      Expanded(child: SizedBox()),
                      Image.asset(
                        'assets/imgs/case1.png',
                        width: 80,
                      ),
                    ],
                  );
                }
              }
            },
            separatorBuilder: (context, index) => SizedBox(
                  height: 30,
                )),
        SizedBox(
          height: 30,
        ),
        Row(
          children: [
            Container(
              width: 50,
              height: 5,
              color: UtilsColors.myOrange,
            ),
            Expanded(
                child: Align(
                    alignment: Alignment.center,
                    child: Cours(listeChapitreCours.length % 2 == 0, ex))),
            Container(
              width: 50,
              height: 5,
              color: UtilsColors.myOrange,
            ),
          ],
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    ChapitreOutputModel chapCurrentx = listeChapitreCours
            .where(
              (ChapitreOutputModel e) => e.enCours && !e.estTermine,
            )
            .firstOrNull ??
        ChapitreOutputModel(
          chapId: 0,
          nomChapitre: "nomChapitre",
          codeChapitre: '654',
          estTermine: false,
          enCours: false,
          exercice: Exercice(
            exerciceId: 1,
            estTermine: false,
            enCours: false,
          ),
          cours: [
            Cour(
              coursId: 1,
              nomCours: "nomCours",
              estTermine: false,
              enCours: false,
            ),
            Cour(
              coursId: 5,
              nomCours: "nomCours",
              estTermine: false,
              enCours: false,
            ),
          ],
        );
    var indexChapCurrentx = listeChapitreCours.indexWhere(
        (chapitre) => chapitre.estTermine == false && chapitre.enCours == true);
    setState(() {
      chapCurrent = chapCurrentx;
      indexChapCurrent = indexChapCurrentx;
    });

    // print(chapCurrent.nomChapitre);
    // print(indexChapCurrent);

    return Expanded(
      child: isLoading
          ? Center(
              child: ApiLoaderUI(
                text: "Chargement des cours...",
              ),
            )
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: 50,
                child: topTitle(listeChapitreCours),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 30),
                      Container(
                        alignment: Alignment.center,
                        width: MediaQuery.of(context).size.width / 1.5,
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          // color: UtilsColors.green,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: buildVue(chapCurrent.exercice),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                            top: 50, left: 30, right: 30, bottom: 20),
                        padding: EdgeInsets.all(15),
                        width: MediaQuery.of(context).size.width,
                        height: 126,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(16)),
                          color: UtilsColors.myOrange,
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: MediaQuery.of(context).size.width,
                              //color: UtilsColors.black,
                              child: Text(
                                //listeChapitreCours[indexChapCurrent + 2].nomChapitre,
                                'Chapitre 2',
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontFamily: 'MontserratA',
                                  fontWeight: FontWeight.w700,
                                  color: UtilsColors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              //color: UtilsColors.black,
                              child: Text(
                                listeChapitreCours[indexChapCurrent + 1]
                                    .nomChapitre,
                                //'Les pronoms personnels',
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontFamily: 'MontserratA',
                                  fontWeight: FontWeight.w700,
                                  color: UtilsColors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 3,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 3,
                              color: UtilsColors.white,
                            ),
                            SizedBox(
                              height: 1,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              //color: UtilsColors.black,
                              child: Text(
                                '${listeChapitreCours[indexChapCurrent + 1].cours.length.toString()} leçons',
                                // '10 leçons',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  fontFamily: 'MontserratA',
                                  fontWeight: FontWeight.w700,
                                  color: UtilsColors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )
            ]),
    );
  }

  Widget topTitle(List<ChapitreOutputModel> liste) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: UtilsColors.black40,
                blurRadius: 5,
              )
            ],
            color: UtilsColors.myOrange,
          ),
          width: MediaQuery.of(context).size.width,
          height: 50,
          child: Row(
            children: [
              GestureDetector(
                  onTap: () {
                    showCustomModalBottomSheet(context, liste);
                  },
                  child: Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                        color: UtilsColors.white,
                        borderRadius: BorderRadius.all(Radius.circular(7))),
                    child: Icon(
                      Icons.arrow_drop_down_rounded,
                      color: UtilsColors.myOrange,
                      size: 20,
                    ),
                  )),
              SizedBox(
                width: 15,
              ),
              Container(
                width: 2,
                height: 30,
                color: UtilsColors.white,
              ),
              SizedBox(
                width: 15,
              ),
              Text(
                'Chapitre 1:',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'MontserratA',
                    fontWeight: FontWeight.w700,
                    color: UtilsColors.white,
                    fontSize: 18),
              ),
              SizedBox(
                width: 5,
              ),
              Text(
                chapCurrent.nomChapitre,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'MontserratA',
                    fontWeight: FontWeight.w700,
                    color: UtilsColors.white,
                    fontSize: 16),
              ),
            ],
          ),
        ),
        Container(
          height: 3,
          width: MediaQuery.of(context).size.width,
          color: UtilsColors.black40,
        ),
      ],
    );
  }

  Widget Cours(bool pair, dynamic cour) {
    var etat;
    // if (cour.enCours && cour.estTermine!) {
    //   etat = 'ec';
    // } else if (cour.enCours! && cour.estTermine) {
    //   etat = 'f';
    // } else {
    //   etat = 'af';
    // }

    if (!cour.enCours! && !cour.estTermine!) {
      etat = 'af';
    } else if (!cour.enCours! && cour.estTermine!) {
      etat = 'f';
    } else {
      etat = 'ec';
    }
    Color contour;
    Color fond;
    if (etat == 'ec') {
      contour = UtilsColors.myOrange;
      fond = UtilsColors.myOrange;
    } else if (etat == 'f') {
      contour = UtilsColors.white;
      fond = UtilsColors.myOrange;
    } else {
      contour = UtilsColors.myOrange;
      fond = UtilsColors.black40.withOpacity(0.2);
    }

    // if (etat == 'ec') {
    //   contour = UtilsColors.white;
    //   fond = UtilsColors.myOrange;
    // } else if (etat == 'f') {
    //   contour = UtilsColors.myOrange;
    //   fond = UtilsColors.myOrange;
    // } else {
    //   contour = UtilsColors.myOrange;
    //   fond = UtilsColors.black40.withOpacity(0.2);
    // }
    return Stack(
  children: [
    Container(
      width: 100, // Assurez-vous que le Container a une largeur définie
      height: 100,
      child: GestureDetector(
        onTap: () {
          popupCours(context, etat, cour, chapCurrent.chapId);
        },
        child: Stack(
          children: [
            Transform.rotate(
              angle: pair ? 0.7 : 2.4,
              child: ClipOval(
                child: Container(
                  width: 100,
                  height: 80,
                  decoration: BoxDecoration(
                    color: contour,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 3,
              left: 3,
              child: Transform.rotate(
                angle: pair ? 0.7 : 2.4,
                child: ClipOval(
                  child: Container(
                    width: 93,
                    height: 73,
                    decoration: BoxDecoration(
                      color: UtilsColors.backgroundColor,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10,
              left: 10,
              child: Transform.rotate(
                angle: pair ? 0.7 : 2.4,
                child: ClipOval(
                  child: Container(
                    width: 80,
                    height: 60,
                    decoration: BoxDecoration(
                      color: fond,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    if (etat == 'ec')
      Container(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Positioned(
              top: _animation.value - 50, // Animation contrôlant la position verticale
              child: child!,
            );
          },
          child: SpeechBubble(
            nipLocation: NipLocation.BOTTOM,
            //borderRadius: BorderRadius.circular(15),
            //height: 30,
            color: UtilsColors.green,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                'Commencer',
                style: TextStyle(
                  fontSize: 9,
                  color: Colors.white,
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ),
      ),
  ],
);

  }

  void showCustomModalBottomSheet(
      BuildContext context, List<ChapitreOutputModel> liste) {
    showCupertinoModalBottomSheet(
      context: context,
      builder: (context) => CustomModalBottomSheet(liste: liste),
    );
  }
}
