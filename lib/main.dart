import 'vues/components/screens/resultGame.dart';
import 'vues/screens/auth/connexion/ConnexionView.dart';
import 'vues/screens/auth/inscription/step4_email.dart';
import 'vues/screens/auth/inscription/step5_OTP.dart';
import 'vues/screens/auth/motDePasseOublie/MotDePasseOuublieView.dart';
import 'vues/screens/auth/welcomeToAuth.dart';
import 'vues/screens/home.dart';
import 'vues/screens/menu/MenuView.dart';
import 'vues/stateManagement/changeNotifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Notifier(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {

  // late isLoading = 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          // appBar: AppBar(title: Text('Dessiner des formes')),
          body: WelcomeToAuth(),//Homeview() //
    ),
    debugShowCheckedModeBanner: false,);
  }
}
