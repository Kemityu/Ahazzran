import 'dart:convert';
import 'dart:ui';

import 'package:app/models/cours_output_model.dart';


List<EvaluationOutputModel> evaluationOutputModelFromMap(String str) =>
    List<EvaluationOutputModel>.from(
        json.decode(str).map((x) => EvaluationOutputModel.fromMap(x)));

String evaluationOutputModelToMap(List<EvaluationOutputModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class EvaluationOutputModel {
  Evaluation? response;

  EvaluationOutputModel({
    required this.response,
  });

  factory EvaluationOutputModel.fromMap(Map<String, dynamic> json) =>
      EvaluationOutputModel(
        response: json != null ? Evaluation.fromMap(json) : null,
      );

  Map<String, dynamic> toMap() => {
        "response": response?.toMap(),
      };
}

class Evaluation {
  String codeTemplate;
  int templateId;
  int dictionnaireId;
  int contenuLangueId;
  String nomQuiz;
  String? correctMotLangue;
  String? correctAudio;
  List<Mot>? propositionFr;
  List<Mot>? motLangues;
  List<Pictures>? picture;
  String? motFrancais;
  List<Mot>? propositionLang;
  List<Audios>? audios;
  String? audio;
  String? enonce;

  Evaluation({
    required this.codeTemplate,
    required this.templateId,
    required this.nomQuiz,
    required this.dictionnaireId,
    required this.contenuLangueId,
    this.correctMotLangue,
    this.correctAudio,
    this.propositionFr,
    this.motLangues,
    this.picture,
    this.motFrancais,
    this.propositionLang,
    this.audios,
    this.audio,
    this.enonce,
  });

  factory Evaluation.fromJson(String str) =>
      Evaluation.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Evaluation.fromMap(Map<String, dynamic> json) => Evaluation(
        nomQuiz: json["nomQuiz"],
        correctMotLangue: json["correctMotLangue"],
        correctAudio: json["correctAudio"],
        motFrancais: json["motFrancais"],
        audio: json["audio"],
        enonce: json["enonce"],
        templateId: json["templateId"] != null ? json["templateId"] : 0,
        contenuLangueId: json["contenuLangueId"] != null ? json["contenuLangueId"] : 0,
        dictionnaireId: json["dictionnaireId"] != null ? json["dictionnaireId"] : 0,
        codeTemplate: json["codeTemplate"],
        propositionFr: json["propositionFr"] == null
            ? []
            : List<Mot>.from(json["propositionFr"]!.map((x) => Mot.fromMap(x))),
        motLangues: json["motLangues"] == null
            ? []
            : List<Mot>.from(json["motLangues"]!.map((x) => Mot.fromMap(x))),
        picture: json["pictures"] == null
            ? []
            : List<Pictures>.from(
                json["pictures"]!.map((x) => Pictures.fromMap(x))),
        propositionLang: json["propositionLang"] == null
            ? []
            : List<Mot>.from(
                json["propositionLang"]!.map((x) => Mot.fromMap(x))),
        audios: json["audios"] == null
            ? []
            : List<Audios>.from(json["audios"]!.map((x) => Audios.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
    "codeTemplate": codeTemplate,
        "templateId": templateId,
        "dictionnaireId": dictionnaireId,
        "contenuLangueId": contenuLangueId,
        "nomQuiz": nomQuiz,
        "correctMotLangue": correctMotLangue,
        "correctAudio": correctAudio,
        "propositionFr": propositionFr == null
            ? []
            : List<dynamic>.from(propositionFr!.map((x) => x.toMap())),
        "motLangues": motLangues == null
            ? []
            : List<dynamic>.from(motLangues!.map((x) => x.toMap())),
        "picture": picture == null
            ? []
            : List<dynamic>.from(picture!.map((x) => x.toMap())),
        "motFrancais": motFrancais,
        "propositionLang": propositionLang == null
            ? []
            : List<dynamic>.from(propositionLang!.map((x) => x.toMap())),
        "audios": audios == null
            ? []
            : List<dynamic>.from(audios!.map((x) => x.toMap())),
        "audio": audio,
        "enonce": enonce,
      };
}

// class Audio {
//   String audio;
//   int id;

//   Audio({
//     required this.audio,
//     required this.id,
//   });

//   factory Audio.fromJson(String str) => Audio.fromMap(json.decode(str));

//   String toJson() => json.encode(toMap());

//   factory Audio.fromMap(Map<String, dynamic> json) => Audio(
//         audio: json["audio"],
//         id: json["id"],
//       );

//   Map<String, dynamic> toMap() => {
//         "audio": audio,
//         "id": id,
//       };
// }

// class Picture {
//   String picture;
//   int id;

//   Picture({
//     required this.picture,
//     required this.id,
//   });

//   factory Picture.fromJson(String str) => Picture.fromMap(json.decode(str));

//   String toJson() => json.encode(toMap());

//   factory Picture.fromMap(Map<String, dynamic> json) => Picture(
//         picture: json["picture"],
//         id: json["id"],
//       );

//   Map<String, dynamic> toMap() => {
//         "picture": picture,
//         "id": id,
//       };
// }

class Mot {
  String mot;
  int id;

  Mot({
    required this.mot,
    required this.id,
  });

  factory Mot.fromJson(String str) => Mot.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Mot.fromMap(Map<String, dynamic> json) => Mot(
        mot: json["mot"],
        id: json["id"],
      );

  Map<String, dynamic> toMap() => {
        "mot": mot,
        "id": id,
      };
}

class Proposition {
  String mot;
  bool correct;

  Proposition({
    required this.mot,
    required this.correct,
  });

  factory Proposition.fromJson(String str) =>
      Proposition.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Proposition.fromMap(Map<String, dynamic> json) => Proposition(
        mot: json["mot"],
        correct: json["correct"],
      );

  Map<String, dynamic> toMap() => {
        "mot": mot,
        "correct": correct,
      };
}
