import 'dart:ui';

import 'package:app/models/chapitre_output_model.dart';
import 'package:app/vues/screens/menu/popupCours.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class CustomModalBottomSheet extends StatelessWidget {
  List<ChapitreOutputModel> liste;
  CustomModalBottomSheet({super.key, required this.liste});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: UtilsColors.white,
      child: Container(
        padding: EdgeInsets.all(15),
        height: MediaQuery.of(context).size.height / 1.25,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.book,
                  color: UtilsColors.black,
                  size: 30,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  'Mes cours',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    color: UtilsColors.black,
                    fontSize: 22,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 7,
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 3,
              color: UtilsColors.black,
            ),
            SizedBox(
              height: 20,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: this.liste.length,
                itemBuilder: (context, index) {
                  return Chapitres(
                    chapitres: liste[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Chapitres extends StatelessWidget {
  //final String etat;
  final ChapitreOutputModel chapitres;
  Chapitres({super.key, required this.chapitres});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      width: MediaQuery.of(context).size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                constraints: BoxConstraints(maxWidth: 250),
                child: Text(
                  chapitres.nomChapitre,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w700,
                    color: UtilsColors.myOrange,
                    fontSize: 20,
                  ),
                ),
              ),
              Expanded(child: SizedBox()),
              Image.asset(
                'assets/imgs/case1.png',
                width: 80,
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            height: 250, // Ajustez cette hauteur selon vos besoins
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 1,
                mainAxisSpacing: 5,
              ),
              physics: NeverScrollableScrollPhysics(),
              itemCount: chapitres.cours.length,
              itemBuilder: (context, index) {
                var etat;
                if (chapitres.cours[index].enCours! &&
                    chapitres.cours[index].estTermine!) {
                  etat = 'ec';
                } else if (!chapitres.cours[index].enCours! &&
                    chapitres.cours[index].estTermine!) {
                  etat = 'f';
                } else {
                  etat = 'af';
                }
                Color contour;
                Color fond;

                if (etat == 'ec') {
                  contour = UtilsColors.white;
                  fond = UtilsColors.myOrange;
                } else if (etat == 'f') {
                  contour = UtilsColors.myOrange;
                  fond = UtilsColors.myOrange;
                } else {
                  contour = UtilsColors.myOrange;
                  fond = UtilsColors.black40.withOpacity(0.2);
                }
                return GestureDetector(
                    onTap: () {
                      popupCours(context, etat, chapitres.cours[index], chapitres.chapId);
                    },
                    child: Container(
                        padding: EdgeInsets.all(2),
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: etat == 'f'
                                    ? UtilsColors.myOrange
                                    : UtilsColors.black,
                                width: 3),
                            borderRadius:
                                BorderRadius.all(Radius.circular(10))),
                        child: Container(
                          decoration: BoxDecoration(
                              color: etat != 'af'
                                  ? UtilsColors.myOrange
                                  : UtilsColors.backgroundColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: Center(
                            child: Text(
                              'Leçon ${index + 1}',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w700,
                                color: etat != 'af'
                                    ? UtilsColors.white
                                    : UtilsColors.myBlueS,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        )));
              },
            ),
          ),
        ],
      ),
    );
  }
}
