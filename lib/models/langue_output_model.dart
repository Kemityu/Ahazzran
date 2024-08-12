// To parse this JSON data, do
//
//     final langueOutputModel = langueOutputModelFromMap(jsonString);

import 'dart:convert';

List<LangueOutputModel> langueOutputModelFromMap(String str) =>
    List<LangueOutputModel>.from(
        json.decode(str).map((x) => LangueOutputModel.fromMap(x)));

class LangueOutputModel {
  int? langueId;
  String? nom;
  String? codeLangue;

  LangueOutputModel({
    this.langueId,
    this.nom,
    this.codeLangue,
  });

  factory LangueOutputModel.fromMap(Map<String, dynamic> json) =>
      LangueOutputModel(
        langueId: json["langueId"],
        nom: utf8.decode(json["nom"].toString().codeUnits),
        codeLangue: json["codeLangue"],
      );

  Map<String, dynamic> toMap() => {
        "langueId": langueId,
        "nom": nom,
        "codeLangue": codeLangue,
      };
}
