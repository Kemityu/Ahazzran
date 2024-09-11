import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/vues/screens/home.dart';
import 'package:get_storage/get_storage.dart';
import 'vues/screens/auth/welcomeToAuth.dart';
import 'vues/stateManagement/changeNotifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await GetStorage.init();
  runApp(
    ChangeNotifierProvider(
      create: (context) => Notifier(),
      child: MyApp(),
    ),
  );
  Future.delayed(Duration(seconds: 3), () {
    FlutterNativeSplash.remove();
  });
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
