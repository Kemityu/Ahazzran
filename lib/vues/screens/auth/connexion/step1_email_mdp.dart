import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/vues/screens/auth/motDePasseOublie/MotDePasseOuublieView.dart';
import 'package:app/vues/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../services/dataServices/auth_api_service.dart';
import '../../../components/input/inputComponent.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';

class Step1_Email_MDP extends StatefulWidget {
  Step1_Email_MDP({super.key});

  @override
  _Step1_Email_MDP createState() => _Step1_Email_MDP();
}

class _Step1_Email_MDP extends State<Step1_Email_MDP> with AuthApiService {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late bool error = false;
  late bool _PasswordIsVisible = false;

  final RegExp emailRegExp =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  // final RegExp passwordRegExp = RegExp(
  //     r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');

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
    _controller2.dispose();
    super.dispose();
  }

  void _goToHomeView(Map<String, String> input) async {
    var res = await connexion(input);
    if (res.status == 'Succes') {
      // final prefs = await SharedPreferences.getInstance();
      // await prefs.setString('token', res.token);

      
      print(res.token);
      print(res.langueId);
      print(res.apprenantId);
      
      LocalStorage.saveToken(res.token!);
      LocalStorage.saveLangueId(res.langueId!);
      LocalStorage.saveUserId(res.apprenantId!);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Homeview()),
      );
    } else {
      setState(() {
        error = true;
      });
    }
  }

  void _goToMDPpoublie() async {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MotDePasseOuublieView()),
      );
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
          child: Stack(children: [
        
           Column(
            children: [
              Container(
                height: screenHeight * 0.209,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Image.asset("assets/imgs/fig2.png", width: screenWidth, height: screenHeight,),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: screenHeight * 0.2,
                        padding: EdgeInsets.fromLTRB(45, 60, 45, 0),
                        child: Text(
                          'Connexion',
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
                  padding: EdgeInsets.symmetric(vertical: 40, horizontal: 30),
                  child: Column(
                    children: [
                      Text(
                        'Renseigne ton mail et ton mot de passe',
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
                                controller: _controller1,
                                name: "E-mail",
                                obscureText: false,
                              ),
                              SizedBox(
                                height: screenHeight * 0.01,
                              ),
                              InputComponent(
                                controller: _controller2,
                                name: "Mot de passe",
                                obscureText: !_PasswordIsVisible,
                                suffix: IconButton(
                                  icon: Icon(
                                    _PasswordIsVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _PasswordIsVisible = !_PasswordIsVisible;
                                    });
                                  },
                                ),
                              ),
                              SizedBox(
                                height: screenHeight * 0.001,
                              ),
                              Container(
                                alignment: Alignment.centerRight,
                                width: MediaQuery.of(context).size.width,
                                child: TextButton(onPressed: _goToMDPpoublie, child: Text(
                                  'Mot de passe oublié',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w300,
                                    color: UtilsColors.black,
                                    fontSize: 14,
                                  ),
                                ),),
                              )
                              ,
                              SizedBox(
                                height: screenHeight * 0.001,
                              ),
                              if (this.error)
                                Text(
                                  'E-mail ou mot de passe incorrect',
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
              ),],),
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
                      if (emailRegExp.hasMatch(_controller1.text) &&
                          _controller2.text != '') {
                        _goToHomeView({
                          "email": _controller1.text,
                          "password": _controller2.text
                        });
                      }
                    },
                    child: Text(
                      "Continuer",
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w700,
                        color: emailRegExp.hasMatch(_controller1.text) &&_controller2.text != ''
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
