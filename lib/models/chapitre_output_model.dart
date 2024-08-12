// // To parse this JSON data, do
// //
// //     final chapitreCours = chapitreCoursFromJson(jsonString);

// import 'dart:convert';

// ChapitreOutputModel chapitreCoursFromJson(String str) => ChapitreOutputModel.fromJson(json.decode(str));

// List<ChapitreOutputModel> listChapitreCoursFromJson(String str) {
//   final jsonData = json.decode(str) as List<dynamic>;
//   return jsonData.map((item) => ChapitreOutputModel.fromJson(item as Map<String, dynamic>)).toList();
// }

// String chapitreCoursToJson(ChapitreOutputModel data) => json.encode(data.toJson());

// class ChapitreOutputModel {
//     String nomChapitre;
//     String codeChapitre;
//     bool estTermine;
//     bool enCours;
//     List<Cour> cours;

//     ChapitreOutputModel({
//         required this.nomChapitre,
//         required this.codeChapitre,
//         required this.estTermine,
//         required this.enCours,
//         required this.cours,
//     });

//     factory ChapitreOutputModel.fromJson(Map<String, dynamic> json) => ChapitreOutputModel(
//         nomChapitre: json["nomChapitre"],
//         codeChapitre: json["codeChapitre"],
//         estTermine: json["estTermine"],
//         enCours: json["enCours"],
//         cours: List<Cour>.from(json["cours"].map((x) => Cour.fromJson(x))),
//     );

//     Map<String, dynamic> toJson() => {
//         "nomChapitre": nomChapitre,
//         "codeChapitre": codeChapitre,
//         "estTermine": estTermine,
//         "enCours": enCours,
//         "cours": List<dynamic>.from(cours.map((x) => x.toJson())),
//     };
// }

// class Cour {
//     int coursId;
//     String nomCours;
//     bool estTermine;
//     bool enCours;

//     Cour({
//         required this.coursId,
//         required this.nomCours,
//         required this.estTermine,
//         required this.enCours,
//     });

//     factory Cour.fromJson(Map<String, dynamic> json) => Cour(
//         coursId: json["coursId"],
//         nomCours: json["nomCours"],
//         estTermine: json["estTermine"],
//         enCours: json["enCours"],
//     );

//     Map<String, dynamic> toJson() => {
//         "coursId": coursId,
//         "nomCours": nomCours,
//         "estTermine": estTermine,
//         "enCours": enCours,
//     };
// }

import 'dart:convert';

class Cour {
  int coursId;
  String nomCours;
  bool estTermine;
  bool enCours;

  Cour({
    required this.coursId,
    required this.nomCours,
    required this.estTermine,
    required this.enCours,
  });

  factory Cour.fromJson(Map<String, dynamic> json) {
    return Cour(
      coursId: json['coursId'],
      nomCours: json['nomCours'],
      estTermine: json['estTermine'],
      enCours: json['enCours'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'coursId': coursId,
      'nomCours': nomCours,
      'estTermine': estTermine,
      'enCours': enCours,
    };
  }
}

class ChapitreOutputModel {
  String nomChapitre;
  String codeChapitre;
  bool estTermine;
  bool enCours;
  List<Cour> cours;

  ChapitreOutputModel({
    required this.nomChapitre,
    required this.codeChapitre,
    required this.estTermine,
    required this.enCours,
    required this.cours,
  });

  factory ChapitreOutputModel.fromJson(Map<String, dynamic> json) {
    var list = json['cours'] as List;
    List<Cour> coursList = list.map((i) => Cour.fromJson(i)).toList();

    return ChapitreOutputModel(
      nomChapitre: json['nomChapitre'],
      codeChapitre: json['codeChapitre'],
      estTermine: json['estTermine'],
      enCours: json['enCours'],
      cours: coursList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nomChapitre': nomChapitre,
      'codeChapitre': codeChapitre,
      'estTermine': estTermine,
      'enCours': enCours,
      'cours': cours.map((v) => v.toJson()).toList(),
    };
  }
}

// Fonction pour convertir une chaîne JSON en une liste de ChapitreOutputModel
List<ChapitreOutputModel> chapitreCoursFromJson(String str) {
  final jsonData = json.decode(str) as List<dynamic>;
  return jsonData.map((item) => ChapitreOutputModel.fromJson(item as Map<String, dynamic>)).toList();
}
