import 'dart:convert';

import 'package:app/models/chapitre_output_model.dart';
import 'package:app/models/cours_output_model.dart';
import 'package:app/models/exercice_output_model.dart';

import '../../models/evaluation_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin EvaluationApiService {
  Future<List<EvaluationOutputModel>?> getEvaluation(String langue) async {
    List<EvaluationOutputModel>? result;

    try {
      String? response = await ApiMethod(isBasic: true)
          .get(ApiEndpoint.evaluation, showResult: true);
      if (response != null) {
        // Décoder la réponse UTF-8 avant de l'utiliser
        String decodedResponse = utf8.decode(response.runes.toList());
        result = evaluationOutputModelFromMap(decodedResponse);
        result.shuffle();
        /*print("API response : $response");
        print("API result: $result");
        print("API decodedResponse : $decodedResponse");*/
      }
    } catch (e) {
      // Gestion des erreurs
      print("Erreur: $e");
    }
    return result;
  }

// Cours
  Future<List<CoursOutputModel>?> getCours(int langId, int coursId) async {
    List<CoursOutputModel>? result;

    try {
      String? response = await ApiMethod(isBasic: false)
          .get("${ApiEndpoint.cours}/$langId/$coursId/cours", showResult: true);

      if (response != null) {
        // Vérifier si la réponse est un JSON valide avant de la décoder
        if (response.isNotEmpty) {
          // Décoder la réponse JSON

          String decodedResponse = utf8.decode(response.runes.toList());
          result = coursOutputModelFromMap(decodedResponse);

          // Mélanger la liste
          result.shuffle();
        } else {
          print("La réponse de l'API est vide");
        }
      } else {
        print("La réponse de l'API est nulle");
      }
    } catch (e) {
      // Gestion des erreurs
      print("Erreur: $e");
    }

    return result;
  }
// Exercice

  Future<List<ExericeOutputModel>?> getExercice(String langue) async {
    List<ExericeOutputModel>? result;

    try {
      String? response = await ApiMethod(isBasic: false)
          .get(ApiEndpoint.exercice, showResult: true);

      if (response != null) {
        // Vérifier si la réponse est un JSON valide avant de la décoder
        if (response.isNotEmpty) {
          // Décoder la réponse JSON

          String decodedResponse = utf8.decode(response.runes.toList());
          result = exericeOutputModelFromMap(decodedResponse);

          // Mélanger la liste
          result.shuffle();
        } else {
          print("La réponse de l'API est vide");
        }
      } else {
        print("La réponse de l'API est nulle");
      }
    } catch (e) {
      // Gestion des erreurs
      print("Erreur: $e");
    }

    return result;
  }

  Future<String?> getEvaluationAsJson(String langue) async {
    List<EvaluationOutputModel>? result = await getEvaluation(langue);
    if (result != null) {
      return evaluationOutputModelToMap(result);
    }
    return null;
  }
}
