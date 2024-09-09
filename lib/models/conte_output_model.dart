// To parse this JSON data, do
//
//     final contesOutputModel = contesOutputModelFromJson(jsonString);

import 'dart:convert';

ContesOutputModel contesOutputModelFromJson(String str) =>
    ContesOutputModel.fromJson(json.decode(str));

String contesOutputModelToJson(ContesOutputModel data) =>
    json.encode(data.toJson());

List<ContesOutputModel> contesOutputModelListFromJson(String str) {
  List<dynamic> jsonList = json.decode(str);

  return List<ContesOutputModel>.from(
      jsonList.map((x) => ContesOutputModel.fromJson(x)));
}

String contesOutputModelListToJson(List<ContesOutputModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ContesOutputModel {
  String nom;
  String contenuConte;
  String audioConte;
  String image;
  bool active;

  ContesOutputModel({
    required this.nom,
    required this.contenuConte,
    required this.audioConte,
    required this.active,
    required this.image,
  });

  factory ContesOutputModel.fromJson(Map<String, dynamic> json) =>
      ContesOutputModel(
        nom: utf8.decode(json["nom"].toString().codeUnits),
        contenuConte: utf8.decode(json["contenuConte"].toString().codeUnits),
        audioConte: json["audioConte"],
        active: json["active"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "nom": nom,
        "contenuConte": contenuConte,
        "audioConte": audioConte,
        "active": active,
        "image": image,
      };
}
