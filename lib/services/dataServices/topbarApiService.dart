import 'dart:convert';

import 'package:app/models/topbarOutput.dart';

import 'api_endpoint.dart';
import 'api_method.dart';

mixin Topbarapiservice {
  Future<Topbaroutputmodel?> getTopBar() async {
    try {
      String? response = await ApiMethod(isBasic: false)
          .get(ApiEndpoint.topbar, showResult: true);
      if (response != null) {
        Map<String, dynamic> jsonMap = json.decode(response);
        return Topbaroutputmodel.fromJson(jsonMap);
      }
    } catch (e) {
      print("Erreur lors de la récupération des données du topbar: $e");
    }
    return null;
  }
}
