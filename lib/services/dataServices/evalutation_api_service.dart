import 'dart:convert';

import 'package:app/services/dataServices/local_storage.dart';

import '../../models/cours_output_model.dart';
import '../../models/evaluation_output_model.dart';
import '../../models/exercice_output_model.dart';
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
  Future<List<CoursOutputModel>?> getCours(
      int langId, int coursId, String type) async {
    List<CoursOutputModel>? result;

    try {
      final token = LocalStorage.getToken();
      if (token == null) {
        throw Exception('No token found');
      }
      final response = await ApiMethod(isBasic: false)
          .get("${ApiEndpoint.cours}/$langId/$coursId/$type", showResult: true);
      print(langId);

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

  Future<List<ExericeOutputModel>?> getExercice() async {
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
