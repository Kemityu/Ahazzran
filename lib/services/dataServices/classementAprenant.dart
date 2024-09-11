import 'dart:convert';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin ClassementAprenantApiService {
  Future<int> fetchLearnerRank() async {
    try {
      String? response = await ApiMethod(isBasic: false)
          .get(ApiEndpoint.apprenantClassement, showResult: true);

      if (response != null) {
        return int.parse(response);
      } else {
        throw Exception('La réponse est nulle');
      }
    } catch (e) {
      throw e;
    }
  }
}
