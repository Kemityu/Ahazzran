// To parse this JSON data, do
//
//     final modifiermdpOutputModel = modifiermdpOutputModelFromMap(jsonString);

import 'dart:convert';

ModifiermdpOutputModel modifiermdpOutputModelFromMap(String str) => ModifiermdpOutputModel.fromMap(json.decode(str));

String modifiermdpOutputModelToMap(ModifiermdpOutputModel data) => json.encode(data.toMap());

class ModifiermdpOutputModel {
    String motDePasse;
    int id;

    ModifiermdpOutputModel({
        required this.motDePasse,
        required this.id,
    });

    factory ModifiermdpOutputModel.fromMap(Map<String, dynamic> json) => ModifiermdpOutputModel(
        motDePasse: json["motDePasse"],
        id: json["id"],
    );

    Map<String, dynamic> toMap() => {
        "motDePasse": motDePasse,
        "id": id,
    };
}
