// To parse this JSON data, do
//
//     final exericeOutputModel = exericeOutputModelFromMap(jsonString);

import 'dart:convert';

List<ExericeOutputModel> exericeOutputModelFromMap(String str) => List<ExericeOutputModel>.from(json.decode(str).map((x) => ExericeOutputModel.fromMap(x)));

String exericeOutputModelToMap(List<ExericeOutputModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class ExericeOutputModel {
    String nomQuiz;
    String? audio;
    String? enonce;
    int templateId;
    int? contenuLangueId;
    String codeTemplate;
    String? correctMotLangue;
    String? correctAudio;
    int? dictionnaireId;
    List<MotsFrDtosForCour>? motsFrDtosForCours;
    List<Audio>? audios;
    List<MotLangue>? motLangues;

    ExericeOutputModel({
        required this.nomQuiz,
        this.audio,
        this.enonce,
        required this.templateId,
        this.contenuLangueId,
        required this.codeTemplate,
        this.correctMotLangue,
        this.correctAudio,
        this.dictionnaireId,
        this.motsFrDtosForCours,
        this.audios,
        this.motLangues,
    });

    factory ExericeOutputModel.fromMap(Map<String, dynamic> json) => ExericeOutputModel(
        nomQuiz: json["nomQuiz"],
        audio: json["audio"],
        enonce: json["enonce"],
        templateId: json["templateId"],
        contenuLangueId: json["contenuLangueId"],
        codeTemplate: json["codeTemplate"],
        correctMotLangue: json["correctMotLangue"],
        correctAudio: json["correctAudio"],
        dictionnaireId: json["dictionnaireId"],
        motsFrDtosForCours: json["motsFrDtosForCours"] == null ? [] : List<MotsFrDtosForCour>.from(json["motsFrDtosForCours"]!.map((x) => MotsFrDtosForCour.fromMap(x))),
        audios: json["audios"] == null ? [] : List<Audio>.from(json["audios"]!.map((x) => Audio.fromMap(x))),
        motLangues: json["motLangues"] == null ? [] : List<MotLangue>.from(json["motLangues"]!.map((x) => MotLangue.fromMap(x))),
    );

    Map<String, dynamic> toMap() => {
        "nomQuiz": nomQuiz,
        "audio": audio,
        "enonce": enonce,
        "templateId": templateId,
        "contenuLangueId": contenuLangueId,
        "codeTemplate": codeTemplate,
        "correctMotLangue": correctMotLangue,
        "correctAudio": correctAudio,
        "dictionnaireId": dictionnaireId,
        "motsFrDtosForCours": motsFrDtosForCours == null ? [] : List<dynamic>.from(motsFrDtosForCours!.map((x) => x.toMap())),
        "audios": audios == null ? [] : List<dynamic>.from(audios!.map((x) => x.toMap())),
        "motLangues": motLangues == null ? [] : List<dynamic>.from(motLangues!.map((x) => x.toMap())),
    };
}

class Audio {
    String audio;
    int id;

    Audio({
        required this.audio,
        required this.id,
    });

    factory Audio.fromMap(Map<String, dynamic> json) => Audio(
        audio: json["audio"],
        id: json["id"],
    );

    Map<String, dynamic> toMap() => {
        "audio": audio,
        "id": id,
    };
}

class MotLangue {
    String mot;
    int id;

    MotLangue({
        required this.mot,
        required this.id,
    });

    factory MotLangue.fromMap(Map<String, dynamic> json) => MotLangue(
        mot: json["mot"],
        id: json["id"],
    );

    Map<String, dynamic> toMap() => {
        "mot": mot,
        "id": id,
    };
}

class MotsFrDtosForCour {
    String mot;
    bool correct;
    int id;

    MotsFrDtosForCour({
        required this.mot,
        required this.correct,
        required this.id,
    });

    factory MotsFrDtosForCour.fromMap(Map<String, dynamic> json) => MotsFrDtosForCour(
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
