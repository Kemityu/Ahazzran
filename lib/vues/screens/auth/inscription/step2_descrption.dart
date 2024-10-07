import 'package:app/vues/screens/auth/inscription/step3_evaluation.dart';
import 'package:app/vues/utils/color.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Step2_Description extends StatefulWidget {
  Step2_Description({
    super.key,
  });

  _Step2_Description createState() => _Step2_Description();
}

class _Step2_Description extends State<Step2_Description> {
  late String langue ='';
  late String langueIdd ='';
  @override
  void initState() {
    super.initState();
    getLangue();
  }

  getLangue() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      langue = prefs.getString('selected_language') ?? 'default_language';
      langueIdd = prefs.getString('langueId')?? 'default_language_idd';
    });
    print('la langue  est : $langue est son id est également : $langueIdd');
  }

  goToStep3() async {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => Step3_evaluation(
                  langue: langueIdd,
                )));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: UtilsColors.backgroundColor,
        body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Expanded(
              child: Column(children: [
            Expanded(
                child: Container(
              //width: 150,
              //height: 150,
              //color: Colors.black,
              child: Image.asset('assets/imgs/jeunegarcon.png'),
            )),
            Container(
                margin: EdgeInsets.only(left: 30, right: 30, bottom: 20),
                child: Center(
                    child: Text(
                  "Faisons un test pour évaluer ton niveau en ${langue} ",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w300,
                      color: UtilsColors.black,
                      fontSize: 18),
                )))
          ])),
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
                onPressed: goToStep3,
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
        ]));
  }
}
