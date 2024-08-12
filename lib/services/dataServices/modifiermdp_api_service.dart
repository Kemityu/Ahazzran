
import '../../models/modifiermdp_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin ModifiermdpApiService {
  Future ModifiermdpOutputModel(Map<String, String> input) async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .post(ApiEndpoint.connexion, input, showResult: true);
      if (response != null) {
        
        return modifiermdpOutputModelFromMap(response);
      }
    } catch (e) {}
    return false;
  }
}

fetchProfils() {}
