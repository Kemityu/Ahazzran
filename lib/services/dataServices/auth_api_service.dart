import 'package:app/services/dataServices/outPutStandard.dart';

import '../../models/checkMailOutputModel.dart';
import '../../models/connexion_output_model.dart';
import '../../models/mdpOublieOutputModel.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin AuthApiService {
  Future<OutPutStandard> connexion(Map<String, String> input) async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .post(ApiEndpoint.connexion, input, showResult: true);
      if (response != null) {
        // Convertir la réponse JSON en objet ConnexionOutputModel
        return outPutStandardFromJson(response);
      }
    } catch (e) {}
    return OutPutStandard(status: 'null', message: 'null');
  }

  Future<OutPutStandard> inscription(Map<String, dynamic> input) async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .post(ApiEndpoint.inscription, input, showResult: true);
      if (response != null) {
        return outPutStandardFromJson(response);
      }
    } catch (e) {}
    return OutPutStandard(status: 'null', message: 'null');
  }

  Future<Object> MdpOublieOutputModel(
    Map<String, String> input,
  ) async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .post(ApiEndpoint.motdePasseoublie, input, showResult: true);
      if (response != null) {
        return mdpOublieOutputModelToJson;
      }
    } catch (e) {}
    return false;
  }

  Future<OutPutStandard> checkemail(Map<String, dynamic> input) async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .post(ApiEndpoint.verificationEmail, input, showResult: true);
      if (response != null) {
        OutPutStandard res = outPutStandardFromJson(response);
        return res;
      }
    } catch (e) {}
    return OutPutStandard(status: 'null', message: 'null');
  }
}

// Future<bool> inscription(Map<String, String> input) async {
//   try {
//     String? response = await ApiMethod(isBasic: true)
//         .post(ApiEndpoint.inscription, input, showResult: true);
//     if (response != null) {
//       return true;
//     }
//   } catch (e) {}
//   return false;
// }

// Future<bool> motDePasseOublie(
//   Map<String, String> input,
// ) async {
//   try {
//     String? response = await ApiMethod(isBasic: true)
//         .post(ApiEndpoint.motdePasseoublie, input, showResult: true);
//     if (response != null) {
//       return true;
//     }
//   } catch (e) {}
//   return false;
// }
