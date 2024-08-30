import 'dart:convert';


NiveauOutputModel niveauOutputModelFromJson(String str) => NiveauOutputModel.fromMap(json.decode(str));


class NiveauOutputModel {
  int? niveauId;
  String? nom;
  bool estTermine;
  bool isaReprendre;
  int points;
  int correctAnswers;
  int incorrectAnswers;

  NiveauOutputModel({
    this.niveauId,
    this.nom ,
    this.estTermine = true,
    this.isaReprendre = true,
    this.points = 0,
    this.correctAnswers = 0,
    this.incorrectAnswers = 0,
  });


  factory NiveauOutputModel.fromMap(Map<String, dynamic> json) =>
      NiveauOutputModel(
        niveauId: json["niveauId"],
        estTermine: json["estTermine"] ?? true,
        isaReprendre: json["isaReprendre"] ?? true,
        points: json["points"],
        nom: json["nom"],
        correctAnswers: json["correctAnswers"],
        incorrectAnswers: json["incorrectAnswers"],
      );

  Map<String, dynamic> toMap() => {
        "niveauId": niveauId,
        "estTermine": estTermine,
        "isaReprendre": isaReprendre,
        "points": points,
        "nom": nom,
        "correctAnswers": correctAnswers,
        "incorrectAnswers": incorrectAnswers,
      };
}
