import 'package:shared_preferences/shared_preferences.dart';

import 'step3_mdp.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import '../../../../services/dataServices/auth_api_service.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';

class Step2_OTP extends StatefulWidget {
  Step2_OTP({super.key});

  @override
  _Step2_OTP createState() => _Step2_OTP();
}

class _Step2_OTP extends State<Step2_OTP> with AuthApiService {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isFinish = false;
  String myOTP = '';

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

  void _goToStep3(Map<String, dynamic> input) async {
    final prefs = await SharedPreferences.getInstance();
    var res = await checkemail(input);
    if (res != null) {
      await prefs.setString('otp', input["otp"]);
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
                child: Column(children: [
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
                          padding: EdgeInsets.symmetric(
                              vertical: 50, horizontal: 30),
                          child: Column(children: [
                            Text(
                              "Saisissez à présent le code de validation reçu par mail.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w300,
                                color: UtilsColors.black,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 70),
                            Form(
                                key: _formKey,
                                child: Pinput(
                                    length: 4,
                                    onCompleted: (pin) => setState(() {
                                          myOTP = pin;
                                          isFinish = true;
                                        }),
                                    submittedPinTheme: PinTheme(
                                      width: 56,
                                      height: 56,
                                      textStyle: TextStyle(
                                          fontSize: 20,
                                          color: UtilsColors.white,
                                          fontWeight: FontWeight.w600),
                                      decoration: BoxDecoration(
                                        color: UtilsColors.green,
                                        border: Border.all(
                                            color: UtilsColors.green),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    defaultPinTheme: PinTheme(
                                      width: 56,
                                      height: 56,
                                      textStyle: TextStyle(
                                          fontSize: 20,
                                          color: UtilsColors.green,
                                          fontWeight: FontWeight.w600),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: UtilsColors.green),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ))),
                          ]))),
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
                          if (isFinish) {
                            // _goToStep5({
                            //   "email": _controller.text,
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
                            color: isFinish
                                ? UtilsColors.white
                                : UtilsColors.white40,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ]))));
  }

  // void e_goToStep5(Map<String, dynamic> input) async {
  //   var res = await checkemail(input);
  //   if (res != null) {
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(builder: (context) => Step5_OTP()),
  //     );
  //   }
  // }
}
