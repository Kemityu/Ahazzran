import 'package:app/vues/screens/auth/connexion/ConnexionView.dart';
import 'package:app/vues/screens/auth/inscription/step8_description.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../services/dataServices/auth_api_service.dart';
import '../../../components/input/inputComponent.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';

class Step7_MDP extends StatefulWidget {
  Step7_MDP({super.key});

  @override
  _Step7_MDP createState() => _Step7_MDP();
}

class _Step7_MDP extends State<Step7_MDP> with AuthApiService {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late bool error = false;
  var prefs;
  final RegExp emailRegExp =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  final RegExp passwordRegExp = RegExp(
      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');

  @override
  void initState() {
    super.initState();
    onInit();
    _controller1.addListener(() {
      setState(() {}); // Met à jour l'UI lorsque le texte du contrôleur change
    });
    _controller2.addListener(() {
      setState(() {}); // Met à jour l'UI lorsque le texte du contrôleur change
    });
  }

  onInit() async {
    prefs = await SharedPreferences.getInstance();
  }

  @override
  void dispose() {
    _controller1
        .dispose(); // Libère les ressources lorsqu'elles ne sont plus nécessaires
    _controller2.dispose();
    super.dispose();
  }

  void _goToConnexion(Map<String, dynamic> input) async {
    print(input);
    var res = await inscription(input);
    print(res);
    if (res.status == 'Succes') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Step8_description()),
      );
    } else {
      setState(() {
        error = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Notifier(),
      child: Scaffold(
        body: Container(
          color: UtilsColors.backgroundColor,
          child: Column(
            children: [
              Container(
                height: 180,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Image.asset("assets/imgs/fig2.png"),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 180,
                        padding: EdgeInsets.fromLTRB(45, 60, 45, 0),
                        child: Text(
                          'Inscription',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w700,
                            color: UtilsColors.white,
                            fontSize: 32,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 50, horizontal: 30),
                  child: Column(
                    children: [
                      Text(
                        'Renseigne ton mot de passe',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w300,
                          color: UtilsColors.black,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 70),
                      Expanded(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              InputComponent(
                                  controller: _controller1,
                                  name: "Mot de passe"),
                              SizedBox(
                                height: 10,
                              ),
                              InputComponent(
                                  controller: _controller2,
                                  name: "Confirmez le mot de passe"),
                              if (this.error)
                                Text(
                                  "L'OTP saisi incorrect",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w300,
                                    color: UtilsColors.red,
                                    fontSize: 14,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shadowColor: const Color.fromARGB(0, 173, 22, 22),
                      backgroundColor: UtilsColors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: const Size(250, 50),
                    ),
                    onPressed: () {
                      if (passwordRegExp.hasMatch(_controller2.text) &&
                          passwordRegExp.hasMatch(_controller2.text) &&
                          _controller1.text == _controller2.text) {
                        var email;
                        var langueId;
                        var niveauId;
                        var otp;

                        try {
                          email = prefs.getString('email');
                          langueId = int.parse(prefs.getString('langueId'));
                          niveauId = int.parse(prefs.getString('niveauId'));
                          otp = prefs.getString('otp');
                        } catch (e) {
                          print(e);
                        }

                        _goToConnexion({
                          "email": email,
                          "password": _controller1.text,
                          "confirmPassword": _controller2.text,
                          "langueId": langueId,
                          "niveauId": niveauId,
                          "otp": otp
                        });
                      }
                    },
                    child: Text(
                      "Continuer",
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w700,
                        color: passwordRegExp.hasMatch(_controller2.text) &&
                                passwordRegExp.hasMatch(_controller2.text) &&
                                _controller1.text == _controller2.text
                            ? UtilsColors.white
                            : UtilsColors.white40,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
