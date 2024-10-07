import 'package:shared_preferences/shared_preferences.dart';

import 'step2_OTP.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../services/dataServices/auth_api_service.dart';
import '../../../components/input/inputComponent.dart';
import '../inscription/step6_OTP.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';

class Step1_Email extends StatefulWidget {
  Step1_Email({super.key});

  @override
  _Step1_Email createState() => _Step1_Email();
}

class _Step1_Email extends State<Step1_Email> with AuthApiService {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final RegExp emailRegExp =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {}); // Met à jour l'UI lorsque le texte du contrôleur change
    });
  }

  @override
  void dispose() {
    _controller
        .dispose(); // Libère les ressources lorsqu'elles ne sont plus nécessaires
    super.dispose();
  }

  void _goToStep2(Map<String, dynamic> input) async {
    final prefs = await SharedPreferences.getInstance();
    var res = await checkemail(input);
    if (res != null) {
      await prefs.setString('email', input["email"]);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Step2_OTP()),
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
                height: screenHeight *  0.209,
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
                                controller: _controller,
                                name: "E-mail",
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
                      if (emailRegExp.hasMatch(_controller.text)) {
                        _goToStep2({
                          "email": _controller.text,
                          "inscription": false,
                          "resetPincode": true
                        });
                      }
                    },
                    child: Text(
                      "Continuer",
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w700,
                        color: emailRegExp.hasMatch(_controller.text)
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
