import 'package:app/services/ui/apiLoder.dart';
import 'package:app/vues/screens/auth/inscription/step6_OTP.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../services/dataServices/auth_api_service.dart';
import '../../../components/input/inputComponent.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';

class Step5_Email extends StatefulWidget {
  Step5_Email({super.key});

  @override
  _Step5_Email createState() => _Step5_Email();
}

class _Step5_Email extends State<Step5_Email> with AuthApiService {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late bool isLoading;
  late bool error;

  final RegExp emailRegExp =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

  @override
  void initState() {
    super.initState();
    error = false;
    isLoading = false;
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

  void _goToStep6(Map<String, dynamic> input) async {
    setState(() {
      isLoading = true;
    });
    await checkemail(input).then((res) async {
      if (res.status == 'Succes') {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('email', _controller.text);
        print("exexuté !");
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Step6_OTP()),
        );
      } else {
        setState(() {
          error = true;
        });
      }
    }).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
        double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return ChangeNotifierProvider(
            create: (context) => Notifier(),
            child: Scaffold(
              backgroundColor: UtilsColors.backgroundColor,
              body: isLoading
        ? ApiLoaderUI(text: "Chargement en cours...")
        : Container(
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
                        padding:
                            EdgeInsets.symmetric(vertical: 50, horizontal: 30),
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
                            SizedBox(height: screenHeight * 0.02),
                            Expanded(
                                child: Column(
                              children: [
                                Form(
                                  key: _formKey,
                                  child: Column(
                                    children: [
                                      InputComponent(
                                        controller: _controller,
                                        name: "E-mail", obscureText: false, suffix: null,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01,),
                                if (error)
                                  Text(
                                    'Cet email est déjà utilisé !',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.w300,
                                      color: UtilsColors.red,
                                      fontSize: 14,
                                    ),
                                  ),
                              ],
                            )),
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
                              _goToStep6({
                                "email": _controller.text,
                                "inscription": true,
                                "resetPincode": false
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
