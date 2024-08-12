import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/vues/screens/home.dart';
import 'package:get_storage/get_storage.dart';
import 'vues/screens/auth/welcomeToAuth.dart';
import 'vues/stateManagement/changeNotifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  await GetStorage.init();
  runApp(
    ChangeNotifierProvider(
      create: (context) => Notifier(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    String? token = LocalStorage.getToken();
   Widget homePage = token != null ? Homeview() : WelcomeToAuth();
    return MaterialApp(
      home: Scaffold(
        
        body: homePage, //Homeview() //
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
