import 'package:app/models/conte_output_model.dart';
import 'package:app/services/dataServices/conte_api_service.dart';
import 'package:app/vues/screens/contes/step1_choisirConte.dart';
import 'package:app/vues/screens/contes/step2_lireConte.dart';
import 'package:app/vues/stateManagement/changeNotifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ContesView extends StatefulWidget {
  ContesView({super.key});

  _ContesView createState() => _ContesView();
}

class _ContesView extends State<ContesView> with ConteApiService {
  late int currentIndexWidget = 0;

  late String nom = "";
  late String contenu = "";
  late String audio = "";
  late bool like = true;

  void _toggleWidget(String a, String b, String c, bool d) {
    setState(() {
      if(currentIndexWidget == 0) {
        currentIndexWidget++;
        nom = a;
        contenu = b;
        audio = c;
        like = d;
      }else{
        currentIndexWidget--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> views = [Step1_ChoisirConte(nextStep: _toggleWidget,), Step2_LireConte(comeBackStep: _toggleWidget, nom: nom, contenu: contenu, audio: audio, like: like,)];
    return ChangeNotifierProvider(
        create: (context) => Notifier(),
        child: Expanded(
          child:  views.elementAt(currentIndexWidget),
        ));
  }
}
