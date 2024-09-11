import 'dart:convert';

import '../../models/classement_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin ClassementApiService {
  Future<List<ClassementOutputModel>> listeclassement() async {
    try {
      String? response = await ApiMethod(isBasic: false)
          .get(ApiEndpoint.classement, showResult: true);

      if (response != null) {
        List<dynamic> decodedResponse = jsonDecode(response);
        List<ClassementOutputModel> result = List<ClassementOutputModel>.from(
            decodedResponse.map((e) => ClassementOutputModel.fromMap(e)));
        // decodedResponse.map((e) => conteOutputModelFromMap(e)).toList();
        print(result);
        return result;
      } else {
        throw Exception('Response is null');
      }
    } catch (e) {
      throw e;
    }
  }
}
