import 'dart:convert';

import '../../models/evaluation_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin EvaluationApiService {
  Future<List<EvaluationOutputModel>?>getEvaluation(String langue) async {
    List<EvaluationOutputModel>? result;

    try {
      String? response = await ApiMethod(isBasic: false)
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

  Future<String?> getEvaluationAsJson(String langue) async {
    List<EvaluationOutputModel>? result = await getEvaluation(langue);
    if (result != null) {
      return evaluationOutputModelToMap(result);
    }
    return null;
  }
}
