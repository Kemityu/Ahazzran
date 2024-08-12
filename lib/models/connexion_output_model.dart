// To parse this JSON data, do
//
//     final connexionOutputModel = connexionOutputModelFromJson(jsonString);

import 'dart:convert';

connexionOutputModel connexionOutputModelFromJson(String str) =>
    connexionOutputModel.fromJson(json.decode(str));

String connexionOutputModelToJson(connexionOutputModel data) =>
    json.encode(data.toJson());

class connexionOutputModel {
  String? email;
  String? password;

  connexionOutputModel({
    this.email,
    this.password,
  });

  factory connexionOutputModel.fromJson(Map<String, dynamic> json) =>
      connexionOutputModel(
        email: json["email"],
        password: json["password"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "password": password,
      };
}
