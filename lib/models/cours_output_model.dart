// To parse this JSON data, do
//
//     final coursOutputModel = coursOutputModelFromJson(jsonString);

import 'dart:convert';

import 'package:app/models/evaluation_output_model.dart';

// List<CoursOutputModel> coursOutputModelFromJson(String str) => List<CoursOutputModel>.from(json.decode(str).map((x) => CoursOutputModel.fromJson(x)));

// String coursOutputModelToJson(List<CoursOutputModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
List<CoursOutputModel> coursOutputModelFromMap(String str) =>
    List<CoursOutputModel>.from(
        json.decode(str).map((x) => CoursOutputModel.fromMap(x)));

String coursOutputModelToMap(List<CoursOutputModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class CoursOutputModel {
  Coursss? response;

  CoursOutputModel({
    required this.response,
  });

  factory CoursOutputModel.fromMap(Map<String, dynamic> json) =>
      CoursOutputModel(
        response: json != null ? Coursss.fromMap(json) : null,
      );

  Map<String, dynamic> toMap() => {
        "response": response?.toMap(),
      };
}



class Coursss {
    String nomQuiz;
    String? correctMotLangue;
    String? correctAudio;
    int templateId;
    int? contenuLangueId;
    int? dictionnaireId;
    String codeTemplate;
    List<MotsForCour>? motsFrDtosForCours;
    List<MotLangue>? motLangues;
    List<Pictures>? picture;
    String? motFrancais;
    List<MotsForCour>? motLanguesForCours;
    List<Audios>? audios;
    String? audio;
    String? enonce;

    Coursss({
        required this.nomQuiz,
        this.correctMotLangue,
        this.correctAudio,
        required this.templateId,
        this.contenuLangueId,
        this.dictionnaireId,
        required this.codeTemplate,
        this.motsFrDtosForCours,
        this.motLangues,
        this.picture,
        this.motFrancais,
        this.motLanguesForCours,
        this.audios,
        this.audio,
        this.enonce,
    });

      factory Coursss.fromJson(String str) =>
      Coursss.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

    
     factory Coursss.fromMap(Map<String, dynamic> json) => Coursss(
        nomQuiz: json["nomQuiz"] ?? "",
        correctMotLangue: json["correctMotLangue"] ?? "",
        correctAudio: json["correctAudio"] ?? "",
        templateId: json["templateId"] ?? -2,
        contenuLangueId: json["contenuLangueId"] ?? -2,
        dictionnaireId: json["dictionnaireId"] ?? -2,
        codeTemplate: json["codeTemplate"] ?? "",
        motFrancais: json["motFrancais"] ?? "mot francais",
        audio: json["audio"] ?? "",
        enonce: json["enonce"] ?? "",
        audios: json["audios"] == null ? [] : List<Audios>.from(json["audios"]!.map((x) => Audios.fromMap(x))),
        motsFrDtosForCours: json["motsFrDtosForCours"] == null ? [] : List<MotsForCour>.from(json["motsFrDtosForCours"]!.map((x) => MotsForCour.fromMap(x))),
        motLangues: json["motLangues"] == null ? [] : List<MotLangue>.from(json["motLangues"]!.map((x) => MotLangue.fromMap(x))),
        picture: json["pictures"] == null ? [] : List<Pictures>.from(json["pictures"]!.map((x) => Pictures.fromMap(x))),
        motLanguesForCours: json["motLanguesForCours"] == null ? [] : List<MotsForCour>.from(json["motLanguesForCours"]!.map((x) => MotsForCour.fromMap(x))),
    );

    Map<String, dynamic> toMap() => {
        "nomQuiz": nomQuiz ?? "",
        "correctMotLangue": correctMotLangue ,
        "correctAudio": correctAudio,
        "templateId": templateId,
        "contenuLangueId": contenuLangueId,
        "dictionnaireId": dictionnaireId,
        "codeTemplate": codeTemplate,
        "motsFrDtosForCours": motsFrDtosForCours == null ? [] : List<dynamic>.from(motsFrDtosForCours!.map((x) => x.toMap())),
        "motLangues": motLangues == null ? [] : List<dynamic>.from(motLangues!.map((x) => x.toMap())),
        "pictures": picture == null ? [] : List<dynamic>.from(picture!.map((x) => x.toMap())),
        "motFrancais": motFrancais ?? "gc",
        "motLanguesForCours": motLanguesForCours == null ? [] : List<dynamic>.from(motLanguesForCours!.map((x) => x.toMap())),
        "audios": audios == null ? [] : List<dynamic>.from(audios!.map((x) => x.toMap())),
        "audio": audio,
        "enonce": enonce,
    };
}

class Audios {
    String audio;
    int id;
    int? dictionnaireId;

    Audios({
        required this.audio,
        required this.id,
        this.dictionnaireId,
    });

          factory Audios.fromJson(String str) => Audios.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

    factory Audios.fromMap(Map<String, dynamic> json) => Audios(
        audio: json["audio"],
        id: json["id"],
        dictionnaireId: json["dictionnaireId"] ?? -1,
    );

       Map<String, dynamic> toMap() => {
        "audio": audio,
        "id": id,
        "dictionnaireId": dictionnaireId,
    };
}

class MotLangue {
    String mot;
    int id;

    MotLangue({
        required this.mot,
        required this.id,
    });

      factory MotLangue.fromJson(String str) => MotLangue.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());


    factory MotLangue.fromMap(Map<String, dynamic> json) => MotLangue(
        mot: json["mot"],
        id: json["id"],
    );

    Map<String, dynamic> toMap() => {
        "mot": mot,
        "id": id,
    };
}

class MotsForCour {
    String mot;
    bool correct;
    int id;

    MotsForCour({
        required this.mot,
        required this.correct,
        required this.id,
    });

      factory MotsForCour.fromJson(String str) => MotsForCour.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

    factory MotsForCour.fromMap(Map<String, dynamic> json) => MotsForCour(
        mot: json["mot"],
        correct: json["correct"],
        id: json["id"],
    );

    Map<String, dynamic> toMap() => {
        "mot": mot,
        "correct": correct,
        "id": id,
    };
}

class Pictures {
    String picture;
    int id;
    int? dictionnaireId;

    Pictures({
        required this.picture,
        required this.id,
        this.dictionnaireId,
    });
    
      factory Pictures.fromJson(String str) => Pictures.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());


    factory Pictures.fromMap(Map<String, dynamic> json) => Pictures(
        picture: json["picture"] ?? "aucune image",
        id: json["id"],
        dictionnaireId: json["dictionnaireId"] ?? -1,
    );
        Map<String, dynamic> toMap() => {
        "picture": picture,
        "id": id,
        "dictionnaireId": dictionnaireId,
    };
}
