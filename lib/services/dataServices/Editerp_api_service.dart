import 'dart:convert';
import '../../models/editerp_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin EditerpApiService {
  Future<EditerpOutputModel?> editerP(EditerpOutputModel dataToSend) async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .post(ApiEndpoint.editerp, dataToSend.toMap(), showResult: true);
      if (response != null) {
        List<EditerpOutputModel> models = editerpOutputModelFromMap(response);
        if (models.isNotEmpty) {
          return models.first; // Retourne le premier élément de la liste
        }
      }
    } catch (e) {
      print('Erreur lors de l\'appel à editerP: $e');
    }
    return null;
  }
}
