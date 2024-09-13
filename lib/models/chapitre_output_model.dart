import 'dart:convert';

class Cour {
  int coursId;
  String? nomCours;
  bool? estTermine;
  bool? enCours;

  Cour({
    required this.coursId,
    this.nomCours,
    this.estTermine,
    this.enCours,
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

class Exercice {
  int exerciceId;
    String? nomCours;
  bool? estTermine;
  bool? enCours;

  Exercice({
    required this.exerciceId,
    this.estTermine,
    this.enCours,
  });

  factory Exercice.fromJson(Map<String, dynamic> json) {
    return Exercice(
      exerciceId: json['exerciceId'],
      estTermine: json['estTermine'],
      enCours: json['enCours'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exerciceId': exerciceId,
      'estTermine': estTermine,
      'enCours': enCours,
    };
  }
}

class ChapitreOutputModel {
  int chapId;
  String nomChapitre;
  String codeChapitre;
  bool estTermine;
  bool enCours;
  List<Cour> cours;
  Exercice exercice;

  ChapitreOutputModel({
    required this.chapId,
    required this.nomChapitre,
    required this.codeChapitre,
    required this.estTermine,
    required this.enCours,
    required this.cours,
    required this.exercice,
  });

  factory ChapitreOutputModel.fromJson(Map<String, dynamic> json) {
    var list = json['cours'] as List;
    List<Cour> coursList = list.map((i) => Cour.fromJson(i)).toList();

    return ChapitreOutputModel(
      chapId: json['chapitreId'] ?? 0,
      nomChapitre: json['nomChapitre'] ?? "",
      codeChapitre: json['codeChapitre'] ?? "",
      estTermine: json['estTermine'] ?? false,
      enCours: json['enCours'] ?? false,
      cours: coursList,
      exercice: Exercice.fromJson(json['exercice']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chapitreId': chapId,
      'nomChapitre': nomChapitre,
      'codeChapitre': codeChapitre,
      'estTermine': estTermine,
      'enCours': enCours,
      'cours': cours.map((v) => v.toJson()).toList(),
      'exercice': exercice,
    };
  }
}

// Fonction pour convertir une chaîne JSON en une liste de ChapitreOutputModel
List<ChapitreOutputModel> chapitreCoursFromJson(String str) {
  final jsonData = json.decode(str) as List<dynamic>;
  return jsonData
      .map((item) => ChapitreOutputModel.fromJson(item as Map<String, dynamic>))
      .toList();
}
