import '../../models/editerp_output_model.dart';
import 'api_endpoint.dart';
import 'api_method.dart';

mixin EditerpApiService {
  Future<Object> editerP(EditerpOutputModel dataToSend) async {
    try {
      String? response = await ApiMethod(isBasic: true)
          .post(ApiEndpoint.editerp, dataToSend as Map<String, dynamic>, showResult: true);
      if (response != null) {
        return editerpOutputModelFromMap(response);
      }
    } catch (e) {}
    return false;
  }
}

fetchProfils() {}
