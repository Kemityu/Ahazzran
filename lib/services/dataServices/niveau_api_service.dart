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

  Future<NiveauOutputModel> getNiveauTestEvaluation(
      data, filePath, String val, int id, int langid) async {
    late bool isBasic;

    if (val == "cours") {
      isBasic = false;
    } else {
      isBasic = true;
    }

    try {
      String? response = await ApiMethod(isBasic: isBasic).multipart(
          '${ApiEndpoint.niveauE}/${val}/${id}/${langid}', data, filePath,
          showResult: true);
      if (response != null) {
        NiveauOutputModel result = niveauOutputModelFromJson(response);
        return result;
      } else {
        throw Exception('Response is null');
      }
    } catch (e) {
      throw e;
    }
  }
}
