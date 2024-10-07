import 'package:app/services/dataServices/local_storage.dart';
import '../../../../services/dataServices/auth_api_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:app/vues/screens/home.dart';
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
  final TextEditingController _controller3 = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late bool error = false;
  late bool _PasswordIsVisible = false;
  late bool _ConfirmPasswordIsVisible = false;
  var prefs;
  final RegExp emailRegExp =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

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
    _controller3.addListener(() {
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

  void _goToHomeView(Map<String, dynamic> input) async {
    print(input);
    var res = await inscription(input);
    print(res.message);
    if (res.status == 'Succes') {
      print(res.token);
      print('liD sera ${res.langueId}');
      print(res.apprenantId);

      LocalStorage.saveToken(res.token!);
      LocalStorage.saveLangueId(res.langueId!);
      LocalStorage.saveUserId(res.apprenantId!);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Homeview()),
      );
      ;
    } else {
      setState(() {
        error = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return ChangeNotifierProvider(
      create: (context) => Notifier(),
      child: Scaffold(
        body: Container(
          color: UtilsColors.backgroundColor,
          child: Column(
            children: [
              Container(
                height: screenHeight * 0.209,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Image.asset("assets/imgs/fig2.png",  width: screenWidth,),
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
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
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
                      SizedBox(height: screenHeight * 0.01),
                      Expanded(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              InputComponent(
                                  controller: _controller3,
                                  name: "Entrez un pseudo"),
                              SizedBox(
                                height: screenHeight * 0.01,
                              ),
                              InputComponent(
                                controller: _controller1,
                                name: "Mot de passe",
                                obscureText: !_PasswordIsVisible,
                                suffix: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _PasswordIsVisible = !_PasswordIsVisible;
                                    });
                                  },
                                  icon: Icon(_PasswordIsVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off),
                                ),
                              ),
                              SizedBox(
                                height: screenHeight * 0.01,
                              ),
                              InputComponent(
                                controller: _controller2,
                                name: "Confirmez le mot de passe",
                                obscureText: !_ConfirmPasswordIsVisible,
                                suffix: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _ConfirmPasswordIsVisible =
                                          !_ConfirmPasswordIsVisible;
                                    });
                                  },
                                  icon: Icon(_ConfirmPasswordIsVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off),
                                ),
                              ),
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
                      backgroundColor: UtilsColors.myBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: const Size(250, 50),
                    ),
                    onPressed: () {
                      if (_controller1.text == _controller2.text &&
                          _controller3.text != '' &&
                          _controller2.text != '' &&
                          _controller2.text != '') {
                        var email;
                        var langueId;
                        var niveauId;
                        var otp;
                        var points;

                        try {
                          email = prefs.getString('email');
                          langueId = int.parse(prefs.getString('langueId'));
                          niveauId = int.parse(prefs.getString('niveauId'));
                          otp = prefs.getString('otp');
                          points = int.parse(prefs.getString('points')) ?? 0;
                          print('normalement lID est : $langueId');
                        } catch (e) {
                          print(e);
                        }

                        _goToHomeView({
                          "email": email,
                          "password": _controller1.text,
                          "confirmPassword": _controller2.text,
                          "langueId": langueId,
                          "niveauId": niveauId,
                          "otp": otp,
                          "pseudo": _controller3.text,
                          "xp": points
                        });
                      }
                    },
                    child: Text(
                      "Continuer",
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w700,
                        color: _controller1.text == _controller2.text &&
                                _controller3.text != ''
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
