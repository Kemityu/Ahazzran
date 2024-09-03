import 'package:app/models/infosOutputModel.dart';
import 'package:app/models/outPutStandard.dart';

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

  Future<InfosOutPutModel> getInfos(Map<String, String> input) async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .post(ApiEndpoint.getInfos, input, showResult: true);
      if (response != null) {
        // Convertir la réponse JSON en objet ConnexionOutputModel
        return infosOutPutModelFromJson(response);
      }
    } catch (e) {}
    return InfosOutPutModel(recompense: 0, langue: 'null');
  }

  Future<OutPutStandard> inscription(Map<String, dynamic> input) async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .post(ApiEndpoint.inscription, input, showResult: true);
      if (response != null) {
        return outPutStandardFromJson(response);
      }
    } catch (e) {
      print(e);
    }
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
      print(response);
      if (response != null) {
        return outPutStandardFromJson(response);
      }
    } catch (e) {}
    return OutPutStandard(status: 'null', message: 'null');
  }
}
