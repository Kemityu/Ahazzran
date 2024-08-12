import '../../models/langue_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin LangueApiService {
  Future<List<LangueOutputModel>> listeLangue() async {
    List<LangueOutputModel> result = [];
    try {
      String? response = await ApiMethod(isBasic: false)
          .get(ApiEndpoint.langues, showResult: true);
      if (response != null) {
        result = langueOutputModelFromMap(response);
      }
      // ignore: empty_catches
    } catch (e) {}
    return result;
  }
}
