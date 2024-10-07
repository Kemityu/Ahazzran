import 'dart:convert';
import 'package:app/services/dataServices/local_storage.dart';
import '../../models/niveau_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';
import 'package:flutter/material.dart';

mixin NiveauApiService {
  Future<NiveauOutputModel> getNiveau(int points) async {
    NiveauOutputModel result = NiveauOutputModel();
    try {
      String? response = await ApiMethod(isBasic: true)
          .get('${ApiEndpoint.niveau}/$points', showResult: true);
      if (response != null) {
        result = NiveauOutputModel.fromMap(json.decode(response));
      }
    } catch (e) {
      debugPrint("Error in getNiveau: $e");
    }
    return result;
  }

  Future<NiveauOutputModel> getNiveauTestEvaluation(
      data, filePath, String val, int userId, int langueId) async {
    late bool isBasic;

    isBasic = val != "cours"; // Simplification de la condition

    try {
      // Récupération du token
      final token = LocalStorage.getToken();
      int userId = -1;
      int langueId = -1;

      if (token == null) {
        debugPrint(
            'No token found, using default values: userId = $userId, langueId = $langueId');
        print("l'id de l'user est : $userId, et de sa langue est  $langueId");
      }

      // Utilisation des userId et langueId passés en paramètres
      final response = await ApiMethod(isBasic: isBasic).multipart(
          '${ApiEndpoint.niveauE}/$val/$userId/$langueId', data, filePath,
          showResult: true);

      if (response != null) {
        NiveauOutputModel result = niveauOutputModelFromJson(response);
        return result;
      } else {
        throw Exception('Response is null');
      }
    } catch (e) {
      debugPrint("Error in getNiveauTestEvaluation: $e");
      rethrow; // Relancer l'exception après avoir enregistré le log
    }
  }
}
