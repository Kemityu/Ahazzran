import 'dart:convert';

import '../../models/niveau_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin NiveauApiService {
  Future<NiveauOutputModel> getNiveau(int points) async {
    NiveauOutputModel result = NiveauOutputModel();
    try {
      String? response = await ApiMethod(isBasic: true)
          .get('${ApiEndpoint.niveau}/$points', showResult: true);
      if (response != null) {
        result = NiveauOutputModel.fromMap(json.decode(response));
      }
    } catch (e) {}
    return result;
  }

  Future<NiveauOutputModel> getNiveauTestEvaluation(data, filePath) async {
    NiveauOutputModel result = NiveauOutputModel();
    try {
      String? response = await ApiMethod(isBasic: true).multipart('${ApiEndpoint.niveauE}/evaluation', data, filePath,
          showResult: true);
      if (response != null) {
        result = NiveauOutputModel.fromMap(json.decode(response));
      }
    } catch (e) {}
    return result;
  }
}
