import 'package:app/models/chapitre_output_model.dart';
import 'package:app/models/topbarOutput.dart';
import 'package:app/services/dataServices/chapitre_api_service.dart';
import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/services/dataServices/topbarApiService.dart';
import 'package:flutter/material.dart';

class DataNotifier extends ChangeNotifier with Topbarapiservice, ChapitreApiService {
  static bool isLoading = false;

  Topbaroutputmodel topBarInfo =
      new Topbaroutputmodel(langue: "", recompense: 0);
  ChapitreOutputModel listeChapitreCours = new ChapitreOutputModel(
    chapId: 0,
    nomChapitre: "",
    codeChapitre: '',
    estTermine: false,
    enCours: false,
    exercice: Exercice(
                exerciceId: 1,
                estTermine: false,
                enCours: false,
          ),
    cours: [
      Cour(
        coursId: 0,
        nomCours: "",
        estTermine: false,
        enCours: false,
      ),
      Cour(
        coursId: 0,
        nomCours: "",
        estTermine: false,
        enCours: false,
      ),
    ],
  );

  Future<void> mainFunction() async {
    isLoading = true;
    notifyListeners();
    //////////////////////// GET ////////////////////////

    try {
      // Langue & Recompense
      await getTopBar().then((res) async {
        if (res != null) {
          topBarInfo = res;
        }
      });
      // Chapitre
      // await listeChapitreCours((res) {
      //   listeChapitreCours = res;
      // });
    } catch (error) {
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
