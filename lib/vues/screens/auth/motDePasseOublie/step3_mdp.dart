import 'package:app/vues/screens/auth/connexion/ConnexionView.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../services/dataServices/auth_api_service.dart';
import '../../../components/input/inputComponent.dart';
import '../inscription/step6_OTP.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';

class Step3_Email_MDP extends StatefulWidget {
  Step3_Email_MDP({super.key});

  @override
  _Step3_Email_MDP createState() => _Step3_Email_MDP();
}

class _Step3_Email_MDP extends State<Step3_Email_MDP> with AuthApiService {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late bool _PasswordIsVisible1 = false;
  late bool _PasswordIsVisible2 = false;

  final RegExp emailRegExp = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
  );
  // final RegExp passwordRegExp = RegExp(
  // r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$'
// );


  @override
  void initState() {
    super.initState();
    _controller1.addListener(() {
      setState(() {}); // Met à jour l'UI lorsque le texte du contrôleur change
    });
    _controller2.addListener(() {
      setState(() {}); // Met à jour l'UI lorsque le texte du contrôleur change
    });
  }

  @override
  void dispose() {
    _controller1
        .dispose(); // Libère les ressources lorsqu'elles ne sont plus nécessaires
    _controller2
        .dispose();
    super.dispose();
  }

  void _goToConnexion(Map<String, dynamic> input) async {
    var res = await checkemail(input);
    if (res != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ConnexionView()),
      );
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
                height:screenHeight * 0.209,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Image.asset("assets/imgs/fig2.png",  width: screenWidth,),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 180,
                        padding: EdgeInsets.fromLTRB(45, 60, 45, 0),
                        child: Text(
                          'Mot de passe oublié',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w700,
                            color: UtilsColors.white,
                            fontSize: 22,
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
                        'Renseigne ton mail',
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
                                controller: _controller2,
                                name: "Mot de passe",
                                obscureText: !_PasswordIsVisible1,
                                suffix: IconButton(
                                  icon: Icon(
                                    _PasswordIsVisible1
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _PasswordIsVisible1 = !_PasswordIsVisible1;
                                    });
                                  },
                                )),
                              SizedBox(height: 10,),
                              InputComponent(
                                controller: _controller2,
                                name: "Mot de passe",
                                obscureText: !_PasswordIsVisible2,
                                suffix: IconButton(
                                  icon: Icon(
                                    _PasswordIsVisible2
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _PasswordIsVisible2 = !_PasswordIsVisible2;
                                    });
                                  },
                                )),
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
                    onPressed: () {
                      if (_controller1.text != '' && _controller2.text != '' && _controller2.text == _controller2.text) {
                        // _goToStep5({
                        //   "email": _controller1.text,
                        //   "inscription": true,
                        //   "resetPincode": false
                        // });
                      }
                    },
                    child: Text(
                      "Continuer",
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w700,
                        color: _controller1.text != '' && _controller2.text != '' && _controller2.text == _controller2.text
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
