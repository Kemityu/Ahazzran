import 'dart:convert';

import '../../models/chapitre_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin ChapitreApiService {
  Future<List<ChapitreOutputModel>> listechapitre() async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .get(ApiEndpoint.chapitre, showResult: true);
      print(response);
      if (response != null) {
        // Décodez la réponse JSON
        List<dynamic> decodedResponse = jsonDecode(response);
        
        // Convertissez chaque élément de la liste en ChapitreOutputModel
        List<ChapitreOutputModel> result = decodedResponse
            .map((e) => ChapitreOutputModel.fromJson(e as Map<String, dynamic>))
            .toList();

        //print(result);
        return result;
      } else {
        throw Exception('Response is null');
      }
    } catch (e) {
      throw e;
    }
  }

  // Décodeur personnalisé pour UTF-8
  Object? _utf8Decoder(Object? key, Object? value) {
    if (value is String) {
      return utf8.decode(
          value.codeUnits); // Utilisez utf8.decode pour décoder en UTF-8
    }
    return value;
  }
}
