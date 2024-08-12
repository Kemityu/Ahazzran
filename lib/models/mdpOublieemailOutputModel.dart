import 'dart:convert';

MdpOublieemailOutputModel mdpOublieemailOutputModelFromJson(String str) =>
    MdpOublieemailOutputModel.fromJson(json.decode(str));

String mdpOublieemailOutputModelToJson(MdpOublieemailOutputModel data) =>
    json.encode(data.toJson());

class MdpOublieemailOutputModel {
  String? email;
  bool? inscription;
  bool? resetPincode;

  MdpOublieemailOutputModel({
    this.email,
    this.inscription,
    this.resetPincode,
  });

  factory MdpOublieemailOutputModel.fromJson(Map<String, dynamic> json) =>
      MdpOublieemailOutputModel(
        email: json["email"],
        inscription: json["inscription"],
        resetPincode: json["resetPincode"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "inscription": inscription,
        "resetPincode": resetPincode,
      };
}
