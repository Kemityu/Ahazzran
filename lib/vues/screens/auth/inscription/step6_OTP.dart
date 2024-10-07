import 'package:app/vues/screens/auth/inscription/step7_mdp.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../services/dataServices/auth_api_service.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';

class Step6_OTP extends StatefulWidget {
  Step6_OTP({super.key});

  @override
  _Step6_OTP createState() => _Step6_OTP();
}

class _Step6_OTP extends State<Step6_OTP> with AuthApiService {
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

  void _goToStep7() async {
        final prefs = await SharedPreferences.getInstance();
    if (prefs.getString('otp') != '' && isFinish) {
      await prefs.setString('otp', myOTP);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Step7_MDP()),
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
          backgroundColor: UtilsColors.backgroundColor,
            body: Container(
                color: UtilsColors.backgroundColor,
                child: Column(children: [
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
                            SizedBox(height: screenHeight * 0.05),
                            Form(
                                key: _formKey,
                                child: Pinput(
                                    length: 4,
                                    onCompleted: (pin) => setState(() {
                                          myOTP = pin;
                                          isFinish = true;
                                        }),
                                    submittedPinTheme: PinTheme(
                                      width: screenHeight * 0.05,
                                      height: screenHeight * 0.05,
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
                            _goToStep7();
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
}
