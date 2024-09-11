import 'dart:convert';

import '../../models/chapitre_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin ChapitreApiService {
  Future<List<ChapitreOutputModel>> listechapitre() async {
    try {
      String? response = await ApiMethod(isBasic: false)
          .get(ApiEndpoint.chapitre, showResult: true);
      //print(response);
      if (response != null) {
        // Décodez la réponse JSON
        var decodedResponse = jsonDecode(response);

        // Convertissez chaque élément de la liste en ChapitreOutputModel
        List<ChapitreOutputModel> result = chapitreCoursFromJson(response);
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
