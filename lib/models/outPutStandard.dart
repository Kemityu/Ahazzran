import 'dart:convert';

OutPutStandard outPutStandardFromJson(String str) =>
    OutPutStandard.fromJson(json.decode(str));

String outPutStandardToJson(OutPutStandard data) => json.encode(data.toJson());

class OutPutStandard {
  String status;
  String message;
  String? token;
  int? apprenantId;
  int? langueId;

  OutPutStandard(
      {required this.status,
      required this.message,
      this.token,
      this.apprenantId,
      this.langueId});

  factory OutPutStandard.fromJson(Map<String, dynamic> json) => OutPutStandard(
        status: json["status"],
        message: json["message"],
        token: json["token"] ?? '',
        apprenantId: json["apprenantId"] ?? 0,
        langueId: json["langueId"] ?? 5,
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "token": token,
        "apprenantId": apprenantId,
        "langueId": langueId,
      };
}
