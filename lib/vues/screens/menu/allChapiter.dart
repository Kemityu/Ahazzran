import 'dart:ui';

import 'package:app/models/chapitre_output_model.dart';
import 'package:app/vues/screens/menu/popupCours.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';

class CustomModalBottomSheet extends StatelessWidget {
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
                  color: UtilsColors.myBlueS,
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
                    fontWeight: FontWeight.w700,
                    color: UtilsColors.myBlueS,
                    fontSize: 28,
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
              color: UtilsColors.myBlueS,
            ),
            SizedBox(
              height: 20,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  var varrr = new Cour(coursId: 2, nomCours: "nomCours", estTermine: false, enCours: false);
                  var lliste = [varrr];
                  var varr = new ChapitreOutputModel(nomChapitre: 'nomChapitre', codeChapitre: 'codeChapitre', estTermine: false, enCours: false, cours: lliste);
                  return Chapitres(
                    chapitres: varr,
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
    var etat;
    if(chapitres.enCours){etat = 'ec';}else if(chapitres.estTermine){etat = 'f';}else{etat = 'af';}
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

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      width: MediaQuery.of(context).size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Chapitre 1',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w700,
                  color: UtilsColors.myOrange,
                  fontSize: 20,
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
              itemCount: 5,
              itemBuilder: (context, index) {
                return GestureDetector(
                    onTap: () {
                      popupCours(context, etat);
                    },
                    child: Container(
                        padding: EdgeInsets.all(2),
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: etat == 'f'
                                    ? UtilsColors.myOrange
                                    : UtilsColors.myBlueS,
                                width: 5),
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
                              'Leçon $index',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w700,
                                color: etat != 'af'
                                    ? UtilsColors.white
                                    : UtilsColors.myBlueS,
                                fontSize: 18,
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