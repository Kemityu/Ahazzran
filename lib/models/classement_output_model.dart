// To parse this JSON data, do
//
//     final classementOutputModel = classementOutputModelFromMap(jsonString);

import 'dart:convert';

ClassementOutputModel classementOutputModelFromMap(String str) =>
    ClassementOutputModel.fromMap(json.decode(str));

String classementOutputModelToMap(ClassementOutputModel data) =>
    json.encode(data.toMap());

class ClassementOutputModel {
  String? pseudo;
  int rang;
  int xp;

  ClassementOutputModel({
     this.pseudo,
    required this.rang,
    required this.xp,
  });

  factory ClassementOutputModel.fromMap(Map<String, dynamic> json) =>
      ClassementOutputModel(
        pseudo: json["pseudo"],
        rang: json["rang"],
        xp: json["xp"],
      );

  String? get nom => null;

  Map<String, dynamic> toMap() => {
        "pseudo": pseudo,
        "rang": rang,
        "xp": xp,
      };
}
