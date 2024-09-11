import 'dart:convert';

import '../../models/profil_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin ProfilApiService {
  Future<ProfilOutputModel> getProfil() async {
    ProfilOutputModel result = ProfilOutputModel();
    try {
      String? response = await ApiMethod(isBasic: false)
          .get(ApiEndpoint.profil, showResult: true);
      if (response != null) {
        result = ProfilOutputModel.fromMap(json.decode(response));
      }
      return result;
    } catch (e) {
      throw e;
    }
  }

  Future<List<ProfilOutputModel>> getProfils() async {
    try {
      String? response = await ApiMethod(isBasic: false)
          .get(ApiEndpoint.profil, showResult: true);
      if (response != null) {
        List<dynamic> data = jsonDecode(response);
        List<ProfilOutputModel> result = List<ProfilOutputModel>.from(
            data.map((e) => ProfilOutputModel.fromMap(e)));
        return result;
      }
      return [];
    } catch (e) {
      // Ajoutez un logging pour aider au débogage
      print("Erreur lors de la récupération des profils: $e");
      throw e;
    }
  }
  
}

fetchProfils() {}
