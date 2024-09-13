import 'package:app/vues/screens/auth/connexion/ConnexionView.dart';

import 'inscription/InscriptionView.dart';
import '../../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class WelcomeToAuth extends StatefulWidget {
  WelcomeToAuth({super.key});

  @override
  _WelcomeToAuth createState() => _WelcomeToAuth();
}

class _WelcomeToAuth extends State<WelcomeToAuth> {
  bool allPermissionsGranted = true;

  @override
  void initState() {
    super.initState();
    requestPermissions();
  }

  goToInscription() async {
    if (allPermissionsGranted) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => InscriptionView()));
    } else {
      await requestPermissions();
    }
  }

  goToConnexion() async {
    if (allPermissionsGranted) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => ConnexionView()));
    } else {
      await requestPermissions();
    }
  }
  // goToConnexion(){
  //   Navigator.push(context, MaterialPageRoute(builder: (context) => InscriptionView()));
  // }

  Future<void> requestPermissions() async {
    bool allPermissionsGranted = true;

    PermissionStatus storageStatus = await Permission.storage.request();
    if (storageStatus.isGranted) {
      print("Permission de stockage accordée");
    } else {
      allPermissionsGranted = false;
      print("Permission de stockage refusée");
    }

    // PermissionStatus internetStatus = await Permission. ;
    // if (internetStatus.isGranted) {
    //   print('Permission de internet accordée');
    // } else {
    //   allPermissionsGranted = false;
    //   print('Permission de internet refusée');
    // }

    PermissionStatus microphoneStatus = await Permission.microphone.request();
    if (microphoneStatus.isGranted) {
      print('Permission de microphone accordée');
    } else {
      allPermissionsGranted = false;
      print('Permission de microphone refusée');
    }

    if (allPermissionsGranted) {
      print('Toutes les permissions ont été accordées');
    } else {
      print('Certaines permissions n\'ont pas été accordées');
    }
  }

  @override
  Widget build(BuildContext context) {
     double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
          color: UtilsColors.backgroundColor,
          child: Column(children: [
            Expanded(
                child: Container(
              padding: EdgeInsets.symmetric(vertical: 100, horizontal: 30),
              // color: Colors.red,
              child: Column(
                children: [
                  Expanded(
                      child: Container(
                    //width: 150,
                    //height: 150,
                    //color: Colors.black,
                    child: Image.asset('assets/imgs/jeunegarcon.png'),
                  )),
                  SizedBox(
                    height: 50,
                  ),
                  Text(
                    'Heyy ! Nous sommes heureux de te compter parmis nos membres...',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w300,
                        color: UtilsColors.black,
                        fontSize: 14),
                  ),
                ],
              ),
            )),
            Container(
                height: screenHeight * 0.25,
                child: Stack(children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Image.asset("assets/imgs/fig1.png"),
                  ),
                  Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                          height: screenHeight * 0.55,
                          width: screenWidth * 1,
                          padding: EdgeInsets.fromLTRB(20, 55, 20, 0),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color.fromRGBO(0, 0, 0, 0),
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                          width: 2, color: UtilsColors.white),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    minimumSize: const Size(150, 50),
                                  ),
                                  onPressed: () {
                                    goToConnexion();
                                  },
                                  child: Text(
                                    'Se connecter',
                                    style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.w700,
                                        color: UtilsColors.white,
                                        fontSize: 16),
                                  ),
                                ),
                                SizedBox(
                                  width: screenWidth * 0.035,
                                ),
                                // Expanded(child: SizedBox()),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: UtilsColors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    minimumSize: const Size(150, 50),
                                  ),
                                  onPressed: goToInscription,
                                  child: Text(
                                    "S'inscrire",
                                    style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.w700,
                                        color: Colors.blue,
                                        fontSize: 16),
                                  ),
                                ),
                              ])))
                ]))
          ])),
    );
  }
}
