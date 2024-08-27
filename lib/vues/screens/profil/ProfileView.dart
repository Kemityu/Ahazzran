import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/vues/screens/auth/welcomeToAuth.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';

class ProfileView extends StatefulWidget {
  ProfileView({super.key});
  _ProfileView createState() => _ProfileView();
}

class _ProfileView extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            child: Text(
              'Profil',
              style: TextStyle(
                  fontFamily: 'MontserratA',
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFE5E5E5),
                  fontSize: 32),
                  textAlign: TextAlign.center,
            ),
          )

          //Expanded(child: Container()),
        ],
      ),
    );
  }
}



/*

Align(
              alignment: Alignment.bottomCenter,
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
                height: MediaQuery.of(context).size.height / 1.5,
                child: Align(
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
                      onPressed: () async {
                        await LocalStorage.logout();
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                              builder: (context) => WelcomeToAuth()),
                          (Route<dynamic> route) => false,
                        );
                      },
                      child: Text(
                        "Deconnexion",
                        style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w700,
                            color: UtilsColors.white,
                            fontSize: 18),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            */