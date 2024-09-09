import 'package:app/models/conte_output_model.dart';
import 'package:app/services/dataServices/conte_api_service.dart';
import 'package:app/services/ui/apiLoder.dart';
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
  bool isLoading = true;
  String nom = "";
  String contenu = "";
  String audio = "";
  String image = "";
  bool like = true;

  @override
  void initState() {
    super.initState();
    loadData(); // Ajoutez une méthode pour charger les données
  }

  Future<void> loadData() async {
    try {
      // Exemple de chargement des données
      // Remplacez ceci par l'appel à votre API pour charger les données
      await Future.delayed(Duration(seconds: 2)); // Simule le chargement
      setState(() {
        // Initialisez les variables avec les données chargées
        nom = "Nom du Conte";
        contenu = "Contenu du Conte";
        audio = "Audio du Conte";
        image = "Image du Conte"; 
        like = true;
        isLoading =
            false; // Mettez isLoading à false une fois les données chargées
      });
    } catch (e) {
      print('Erreur lors du chargement des données : $e');
      // Gérer les erreurs
    }
  }

  void _toggleWidget(String a, String b, String c, bool d, String e) {
    setState(() {
      if (currentIndexWidget == 0) {
        currentIndexWidget++;
        nom = a;
        contenu = b;
        audio = c;
        like = d;
        image = e;
        isLoading = false;
      } else {
        currentIndexWidget--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> views = [
      Step1_ChoisirConte(nextStep: _toggleWidget),
      Step2_LireConte(
        comeBackStep: _toggleWidget,
        nom: nom,
        contenu: contenu,
        audio: audio,
        like: like,
        image: image,
      ),
    ];
    return isLoading
        ? Center(
            child: ApiLoaderUI(
              text: "Chargement des contes...",
            ),
          )
        : ChangeNotifierProvider(
            create: (context) => Notifier(),
            child: Expanded(
              child: views.elementAt(currentIndexWidget),
            ),
          );
  }
}
