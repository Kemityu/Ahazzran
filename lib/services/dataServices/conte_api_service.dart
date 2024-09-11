import 'dart:convert';

import '../../models/conte_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin ConteApiService {
  Future<List<ContesOutputModel>> listeconte() async {
    try {
      String? response = await ApiMethod(isBasic: false)
          .get(ApiEndpoint.contes, showResult: true);

      if (response != null) {
        List<ContesOutputModel> result = contesOutputModelListFromJson(response);
        // decodedResponse.map((e) => conteOutputModelFromMap(e)).toList();
        return result;
      } else {
        throw Exception('Response is null');
      }
    } catch (e) {
      throw e;
    }
  }
}
