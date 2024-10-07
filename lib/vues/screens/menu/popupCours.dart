import 'package:app/models/chapitre_output_model.dart';
import 'package:app/vues/screens/menu/cours/cours.dart';
import 'package:app/vues/screens/menu/exercice/exercice.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';

void popupCours(BuildContext context, String etat, dynamic cour, int idChap) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        backgroundColor: UtilsColors.myOrange,
        contentPadding: EdgeInsets.all(15),
        content: Expanded( child: Container(
          width: 100,
          //height: 170,
          // color: UtilsColors.black,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.book,
                    color: UtilsColors.white,
                    size: 20,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Chapitre $idChap',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w700,
                      color: UtilsColors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 7),
              Container(
                width: double.infinity,
                height: 3,
                color: UtilsColors.white,
              ),
              SizedBox(height: 20),
              if (etat != 'af')
                Center(
                    child: Text(
                  cour.nomCours != null ? 'Leçon' : 'Exercice',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w700,
                    color: UtilsColors.white,
                    fontSize: 16,
                  ),
                )),
              if (etat == 'af')
                Center(
                        child: Text(
                  'Terminez la ou les leçons précédente(s).',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w700,
                    color: UtilsColors.white,
                    fontSize: 16,
                  ),
                )),
              SizedBox(height: 5),
              if (etat != 'af' && cour.nomCours != null)
                Center(
                  child: Container(
                    margin: EdgeInsets.only(bottom: 5),
                    //height: 200, // Ajustez cette hauteur selon vos besoins
                    child: Text(
                      cour.nomCours!,
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w700,
                        color: UtilsColors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: UtilsColors.white, // Utils.secondaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    minimumSize: const Size(220, 40),
                  ),
                  onPressed: () {
                    if (etat == 'af') {
                      Navigator.of(context).pop();
                    } else {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => cour.nomCours != null ? Cours(cour: cour) : Exercicee(cour: cour, idChap: idChap)));
                    }
                  },
                  child: Text(
                    etat != 'af' ? 'Commencer' : 'Retour',
                    style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w700,
                        color: UtilsColors.myOrange,
                        fontSize: 18),
                    textAlign: TextAlign.right,
                  ),
                ),
              ),
              SizedBox(
                height: 5,
              ),
            ],
          ),
        ),
        // actions: [
        //   TextButton(
        //     onPressed: () {
        //       Navigator.of(context).pop();
        //     },
        //     child: Text('Close'),
        //   ),
        // ],
      ));
    },
  );
}
